import * as ImagePicker from 'expo-image-picker';
import { router } from 'expo-router';
import { useEffect, useState } from 'react';
import { Image, StyleSheet, Text, View } from 'react-native';

import { colors } from '@/components/theme';
import { Button, Chip, ChipGroup, ErrorText, Field, Label, Loading, Progress, Screen, Title } from '@/components/ui';
import { useAuth } from '@/lib/auth';
import {
  ACTIVITIES,
  AREAS,
  FREE_SLOTS,
  GENDERS,
  GROUP_PREF,
  LANGUAGES,
  LEVELS,
  MAX_INTERESTS,
  MEET_WITH,
  OPEN_TO,
  STORY_PROMPTS,
  TRAVEL_KM,
} from '@/lib/options';
import { supabase } from '@/lib/supabase';
import type { Interest } from '@/lib/types';

const FIRST = 2; // screen 1 (verify phone) is the sign-in screen
const LAST = 7;
const TOTAL = 7;

type Form = {
  fullName: string;
  age: string;
  gender: string | null;
  languages: string[];
  photoPath: string | null;
  photoPreview: string | null; // what to show: a signed URL or a fresh local photo
  newPhoto: ImagePicker.ImagePickerAsset | null;
  homeArea: string | null;
  workArea: string | null;
  travelKm: number | null;
  freeSlots: string[];
  interests: Interest[];
  openTo: string[];
  meetWith: string | null;
  groupPref: string | null;
  stories: Record<string, string>;
  workField: string;
};

const thisYear = new Date().getFullYear();

function toggle<T>(list: T[], item: T): T[] {
  return list.includes(item) ? list.filter((x) => x !== item) : [...list, item];
}

export default function ProfileWizard({ mode }: { mode: 'signup' | 'edit' }) {
  const { session, profile, refreshProfile } = useAuth();
  const userId = session?.user.id ?? '';
  const [form, setForm] = useState<Form | null>(null);
  const [step, setStep] = useState(FIRST);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  // Load what this person already saved, so they can resume or edit.
  useEffect(() => {
    if (!userId) return;
    (async () => {
      const [{ data: interests }, { data: stories }] = await Promise.all([
        supabase.from('interests').select('activity, level').eq('user_id', userId),
        supabase.from('stories').select('prompt_key, body').eq('user_id', userId),
      ]);
      let photoPreview: string | null = null;
      if (profile?.photo_path) {
        const { data } = await supabase.storage.from('avatars').createSignedUrl(profile.photo_path, 3600);
        photoPreview = data?.signedUrl ?? null;
      }
      setForm({
        fullName: profile?.full_name ?? '',
        age: profile?.birth_year ? String(thisYear - profile.birth_year) : '',
        gender: profile?.gender ?? null,
        languages: profile?.languages ?? [],
        photoPath: profile?.photo_path ?? null,
        photoPreview,
        newPhoto: null,
        homeArea: profile?.home_area ?? null,
        workArea: profile?.work_area ?? null,
        travelKm: profile?.travel_km ?? null,
        freeSlots: profile?.free_slots ?? [],
        interests: (interests as Interest[] | null) ?? [],
        openTo: profile?.open_to ?? [],
        meetWith: profile?.meet_with ?? null,
        groupPref: profile?.group_pref ?? null,
        stories: Object.fromEntries((stories ?? []).map((s) => [s.prompt_key, s.body])),
        workField: profile?.work_field ?? '',
      });
      if (mode === 'signup' && profile) {
        setStep(Math.min(Math.max(profile.onboarding_step + 1, FIRST), LAST));
      }
    })();
    // Load once per person; later profile refreshes must not reset the form.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [userId]);

  if (!form) return <Loading />;
  const f = form;
  const set = (patch: Partial<Form>) => setForm({ ...f, ...patch });

  const age = Number(f.age);
  const valid: Record<number, boolean> = {
    2: f.fullName.trim().length > 0 && age >= 18 && age <= 99 && !!f.gender && !!(f.photoPreview || f.newPhoto),
    3: !!f.homeArea && !!f.travelKm && f.freeSlots.length > 0,
    4: f.interests.length > 0,
    5: f.openTo.length > 0,
    6: !!f.meetWith && !!f.groupPref,
    7: true,
  };

  async function pickPhoto(fromCamera: boolean) {
    setError('');
    const perm = fromCamera
      ? await ImagePicker.requestCameraPermissionsAsync()
      : await ImagePicker.requestMediaLibraryPermissionsAsync();
    if (!perm.granted) {
      setError(fromCamera ? 'Camera access is needed for a selfie.' : 'Photo access is needed to pick a photo.');
      return;
    }
    const options: ImagePicker.ImagePickerOptions = {
      mediaTypes: ['images'],
      allowsEditing: true,
      aspect: [1, 1],
      quality: 0.6,
    };
    const result = fromCamera
      ? await ImagePicker.launchCameraAsync({ ...options, cameraType: ImagePicker.CameraType.front })
      : await ImagePicker.launchImageLibraryAsync(options);
    if (!result.canceled && result.assets[0]) {
      set({ newPhoto: result.assets[0], photoPreview: result.assets[0].uri });
    }
  }

  async function uploadPhoto(): Promise<string | null> {
    if (!f.newPhoto) return f.photoPath;
    const type = f.newPhoto.mimeType ?? 'image/jpeg';
    const ext = type.split('/')[1] ?? 'jpg';
    const path = `${userId}/selfie.${ext}`;
    const body = await (await fetch(f.newPhoto.uri)).arrayBuffer();
    const { error: err } = await supabase.storage.from('avatars').upload(path, body, { contentType: type, upsert: true });
    if (err) throw new Error(`Photo upload failed: ${err.message}`);
    set({ newPhoto: null, photoPath: path });
    return path;
  }

  async function saveProfile(fields: Record<string, unknown>) {
    const nextStep = Math.max(profile?.onboarding_step ?? 1, step);
    const { error: err } = await supabase
      .from('profiles')
      .upsert({ id: userId, ...fields, onboarding_step: nextStep });
    if (err) throw new Error(err.message);
  }

  async function saveStep(skipStory = false) {
    switch (step) {
      case 2: {
        const photoPath = await uploadPhoto();
        return saveProfile({
          full_name: f.fullName.trim(),
          birth_year: thisYear - age,
          gender: f.gender,
          languages: f.languages,
          photo_path: photoPath,
        });
      }
      case 3:
        return saveProfile({
          home_area: f.homeArea,
          work_area: f.workArea,
          travel_km: f.travelKm,
          free_slots: f.freeSlots,
        });
      case 4: {
        const keep = f.interests.map((i) => i.activity);
        const del = supabase.from('interests').delete().eq('user_id', userId);
        const { error: delErr } = keep.length
          ? await del.not('activity', 'in', `(${keep.map((k) => `"${k}"`).join(',')})`)
          : await del;
        if (delErr) throw new Error(delErr.message);
        const { error: upErr } = await supabase
          .from('interests')
          .upsert(f.interests.map((i) => ({ user_id: userId, ...i })), { onConflict: 'user_id,activity' });
        if (upErr) throw new Error(upErr.message);
        return saveProfile({});
      }
      case 5:
        return saveProfile({ open_to: f.openTo });
      case 6:
        return saveProfile({ meet_with: f.meetWith, group_pref: f.groupPref });
      case 7: {
        if (!skipStory) {
          const filled = STORY_PROMPTS.filter((p) => f.stories[p.id]?.trim());
          const empty = STORY_PROMPTS.filter((p) => !f.stories[p.id]?.trim()).map((p) => p.id);
          if (empty.length) {
            const { error: delErr } = await supabase
              .from('stories')
              .delete()
              .eq('user_id', userId)
              .in('prompt_key', empty);
            if (delErr) throw new Error(delErr.message);
          }
          if (filled.length) {
            const { error: upErr } = await supabase.from('stories').upsert(
              filled.map((p) => ({ user_id: userId, prompt_key: p.id, body: f.stories[p.id].trim() })),
              { onConflict: 'user_id,prompt_key' },
            );
            if (upErr) throw new Error(upErr.message);
          }
        }
        return saveProfile({
          work_field: skipStory ? profile?.work_field ?? null : f.workField.trim() || null,
          onboarded_at: profile?.onboarded_at ?? new Date().toISOString(),
        });
      }
    }
  }

  async function next(skipStory = false) {
    setError('');
    setBusy(true);
    try {
      await saveStep(skipStory);
      await refreshProfile(); // after the last step, a finished sign-up moves on to Home by itself
      if (step < LAST) setStep(step + 1);
      else if (mode === 'edit') router.back();
    } catch (e) {
      setError(e instanceof Error ? e.message : 'Something went wrong. Please try again.');
    } finally {
      setBusy(false);
    }
  }

  function back() {
    setError('');
    if (step > FIRST) setStep(step - 1);
    else if (mode === 'edit') router.back();
  }

  const footer = (
    <>
      <Button title={step === LAST ? 'Finish' : 'Continue'} onPress={() => next()} disabled={!valid[step]} loading={busy} />
      {step === LAST && mode === 'signup' ? (
        <Button title="Skip for now" variant="text" onPress={() => next(true)} disabled={busy} />
      ) : null}
      {step > FIRST || mode === 'edit' ? <Button title="Back" variant="text" onPress={back} disabled={busy} /> : null}
    </>
  );

  return (
    <Screen footer={footer}>
      <Progress step={step} total={TOTAL} />
      {step === 2 && (
        <>
          <Title subtitle="Real names and a real photo keep everyone safe.">The basics</Title>
          <View style={styles.photoRow}>
            {f.photoPreview ? (
              <Image source={{ uri: f.photoPreview }} style={styles.photo} accessibilityLabel="Your profile photo" />
            ) : (
              <View style={[styles.photo, styles.photoEmpty]}>
                <Text style={styles.photoHint}>Selfie</Text>
              </View>
            )}
            <View style={styles.photoButtons}>
              <Button title="Take a selfie" variant="secondary" onPress={() => pickPhoto(true)} />
              <Button title="Choose a photo" variant="text" onPress={() => pickPhoto(false)} />
            </View>
          </View>
          <Field
            label="Full name"
            value={f.fullName}
            onChangeText={(t) => set({ fullName: t })}
            autoComplete="name"
            textContentType="name"
            autoCapitalize="words"
            placeholder="Your real name"
            maxLength={80}
          />
          <Field
            label="Age"
            value={f.age}
            onChangeText={(t) => set({ age: t.replace(/\D/g, '').slice(0, 2) })}
            keyboardType="number-pad"
            placeholder="18 or over"
          />
          {f.age.length === 2 && age < 18 ? <ErrorText>You need to be 18 or over to join.</ErrorText> : null}
          <View>
            <Label>Gender</Label>
            <ChipGroup>
              {GENDERS.map((g) => (
                <Chip key={g.id} label={g.label} selected={f.gender === g.id} onPress={() => set({ gender: g.id })} />
              ))}
            </ChipGroup>
          </View>
          <View>
            <Label>Languages you speak</Label>
            <ChipGroup>
              {LANGUAGES.map((l) => (
                <Chip
                  key={l}
                  label={l}
                  selected={f.languages.includes(l)}
                  onPress={() => set({ languages: toggle(f.languages, l) })}
                />
              ))}
            </ChipGroup>
          </View>
        </>
      )}

      {step === 3 && (
        <>
          <Title subtitle="We only show plans you can actually get to.">Where and when</Title>
          <View>
            <Label>Home area</Label>
            <ChipGroup>
              {AREAS.map((a) => (
                <Chip key={a} label={a} selected={f.homeArea === a} onPress={() => set({ homeArea: a })} />
              ))}
            </ChipGroup>
          </View>
          <View>
            <Label>Work area (optional)</Label>
            <ChipGroup>
              {AREAS.map((a) => (
                <Chip
                  key={a}
                  label={a}
                  selected={f.workArea === a}
                  onPress={() => set({ workArea: f.workArea === a ? null : a })}
                />
              ))}
            </ChipGroup>
          </View>
          <View>
            <Label>How far will you travel?</Label>
            <ChipGroup>
              {TRAVEL_KM.map((km) => (
                <Chip key={km} label={`${km} km`} selected={f.travelKm === km} onPress={() => set({ travelKm: km })} />
              ))}
            </ChipGroup>
          </View>
          <View>
            <Label>When are you usually free?</Label>
            <ChipGroup>
              {FREE_SLOTS.map((s) => (
                <Chip
                  key={s.id}
                  label={s.label}
                  selected={f.freeSlots.includes(s.id)}
                  onPress={() => set({ freeSlots: toggle(f.freeSlots, s.id) })}
                />
              ))}
            </ChipGroup>
          </View>
        </>
      )}

      {step === 4 && (
        <>
          <Title subtitle={`Pick up to ${MAX_INTERESTS}. For sports, tell us your level.`}>
            Your interests ({f.interests.length}/{MAX_INTERESTS})
          </Title>
          <ChipGroup>
            {ACTIVITIES.map((a) => {
              const on = f.interests.some((i) => i.activity === a.id);
              return (
                <Chip
                  key={a.id}
                  label={a.label}
                  selected={on}
                  onPress={() => {
                    if (on) set({ interests: f.interests.filter((i) => i.activity !== a.id) });
                    else if (f.interests.length < MAX_INTERESTS)
                      set({ interests: [...f.interests, { activity: a.id, level: a.sport ? 'casual' : null }] });
                  }}
                />
              );
            })}
          </ChipGroup>
          {f.interests
            .filter((i) => ACTIVITIES.find((a) => a.id === i.activity)?.sport)
            .map((i) => (
              <View key={i.activity}>
                <Label>{ACTIVITIES.find((a) => a.id === i.activity)?.label} level</Label>
                <ChipGroup>
                  {LEVELS.map((l) => (
                    <Chip
                      key={l.id}
                      label={l.label}
                      selected={i.level === l.id}
                      onPress={() =>
                        set({
                          interests: f.interests.map((x) => (x.activity === i.activity ? { ...x, level: l.id } : x)),
                        })
                      }
                    />
                  ))}
                </ChipGroup>
              </View>
            ))}
        </>
      )}

      {step === 5 && (
        <>
          <Title subtitle="Pick everything you'd like people to reach you for.">I'm open to</Title>
          <ChipGroup>
            {OPEN_TO.map((o) => (
              <Chip
                key={o.id}
                label={o.label}
                selected={f.openTo.includes(o.id)}
                onPress={() => set({ openTo: toggle(f.openTo, o.id) })}
              />
            ))}
          </ChipGroup>
        </>
      )}

      {step === 6 && (
        <>
          <Title subtitle="You can change these any time.">Your comfort</Title>
          <View>
            <Label>Who would you like to meet?</Label>
            <ChipGroup>
              {MEET_WITH.map((o) => (
                <Chip key={o.id} label={o.label} selected={f.meetWith === o.id} onPress={() => set({ meetWith: o.id })} />
              ))}
            </ChipGroup>
          </View>
          <View>
            <Label>Do you prefer</Label>
            <ChipGroup>
              {GROUP_PREF.map((o) => (
                <Chip
                  key={o.id}
                  label={o.label}
                  selected={f.groupPref === o.id}
                  onPress={() => set({ groupPref: o.id })}
                />
              ))}
            </ChipGroup>
          </View>
        </>
      )}

      {step === 7 && (
        <>
          <Title subtitle="Short answers help us find people you'll click with. You can skip this and add it later.">
            Your story
          </Title>
          {STORY_PROMPTS.map((p) => (
            <Field
              key={p.id}
              label={p.label}
              value={f.stories[p.id] ?? ''}
              onChangeText={(t) => set({ stories: { ...f.stories, [p.id]: t } })}
              placeholder={p.placeholder}
              multiline
              maxLength={500}
            />
          ))}
          <Field
            label="Work or study (optional)"
            value={f.workField}
            onChangeText={(t) => set({ workField: t })}
            placeholder="Design, medicine, final-year engineering…"
            maxLength={80}
          />
        </>
      )}

      <ErrorText>{error}</ErrorText>
    </Screen>
  );
}

const styles = StyleSheet.create({
  photoRow: { flexDirection: 'row', alignItems: 'center', gap: 16 },
  photo: { width: 96, height: 96, borderRadius: 48 },
  photoEmpty: { backgroundColor: colors.accentSoft, alignItems: 'center', justifyContent: 'center' },
  photoHint: { color: colors.accent, fontWeight: '600' },
  photoButtons: { flex: 1, gap: 4 },
});

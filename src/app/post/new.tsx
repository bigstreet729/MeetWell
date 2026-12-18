import { router } from 'expo-router';
import { useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';

import { colors } from '@/components/theme';
import { Button, Chip, ChipGroup, ErrorText, Field, Label, Screen, Title } from '@/components/ui';
import { useAuth } from '@/lib/auth';
import { detect } from '@/lib/detect';
import { ACTIVITIES, AREAS, CATEGORIES, FREE_SLOTS, PROMPT_EXAMPLES, TIMERS } from '@/lib/options';
import { supabase } from '@/lib/supabase';

// Type a "Looking for" prompt, check what we understood, pick a timer, post.
export default function NewPrompt() {
  const { profile } = useAuth();
  const [body, setBody] = useState('');
  const [activity, setActivity] = useState<string | null>(null);
  const [category, setCategory] = useState('activity_partner');
  const [area, setArea] = useState<string | null>(profile?.home_area ?? null);
  const [whenSlot, setWhenSlot] = useState<string | null>(null);
  const [hours, setHours] = useState(24);
  const [touched, setTouched] = useState<Record<string, boolean>>({});
  const [showAreas, setShowAreas] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  // Fill the details from the text, unless the person already chose them.
  useEffect(() => {
    const d = detect(body);
    if (!touched.activity) setActivity(d.activity);
    if (!touched.category) setCategory(d.category);
    if (!touched.area) setArea(d.area ?? profile?.home_area ?? null);
    if (!touched.when) setWhenSlot(d.whenSlot);
  }, [body, touched, profile?.home_area]);

  const touch = (k: string) => setTouched({ ...touched, [k]: true });

  async function post() {
    if (!profile) return;
    setError('');
    setBusy(true);
    const { data, error: err } = await supabase
      .from('looking_for')
      .insert({
        user_id: profile.id,
        body: body.trim(),
        activity,
        category,
        area,
        when_slot: whenSlot,
        expires_at: new Date(Date.now() + hours * 3_600_000).toISOString(),
      })
      .select('id')
      .single();
    setBusy(false);
    if (err) return setError(err.message);
    router.replace({ pathname: '/post/[id]', params: { id: String(data.id) } });
  }

  const ready = body.trim().length >= 3;

  return (
    <Screen
      footer={
        <>
          <Button title="Post and find people" onPress={post} disabled={!ready} loading={busy} />
          <Button title="Cancel" variant="text" onPress={() => router.back()} disabled={busy} />
        </>
      }
    >
      <Title subtitle="Say what, where and when. Only people who match will see it, and they can reply until your timer runs out.">
        What are you looking for?
      </Title>
      <Field
        label="Your prompt"
        value={body}
        onChangeText={setBody}
        placeholder="Looking for someone to…"
        multiline
        maxLength={280}
        autoFocus
      />
      {!body && (
        <View>
          <Label>Need an idea?</Label>
          <ChipGroup>
            {PROMPT_EXAMPLES.map((e) => (
              <Chip key={e} label={e} selected={false} onPress={() => setBody(e)} />
            ))}
          </ChipGroup>
        </View>
      )}

      {ready && (
        <>
          <View>
            <Label>Kind</Label>
            <ChipGroup>
              {CATEGORIES.map((c) => (
                <Chip
                  key={c.id}
                  label={c.label}
                  selected={category === c.id}
                  onPress={() => {
                    touch('category');
                    setCategory(c.id);
                  }}
                />
              ))}
            </ChipGroup>
          </View>

          <View>
            <Label>Activity</Label>
            <ChipGroup>
              {(activity ? [ACTIVITIES.find((a) => a.id === activity)!, ...ACTIVITIES.filter((a) => a.id !== activity)] : ACTIVITIES)
                .map((a) => (
                  <Chip
                    key={a.id}
                    label={a.label}
                    selected={activity === a.id}
                    onPress={() => {
                      touch('activity');
                      setActivity(activity === a.id ? null : a.id);
                    }}
                  />
                ))}
            </ChipGroup>
          </View>

          <View>
            <Label>Where</Label>
            <ChipGroup>
              {(showAreas ? AREAS : [area ?? profile?.home_area].filter((a): a is string => !!a)).map((a) => (
                <Chip
                  key={a}
                  label={a}
                  selected={area === a}
                  onPress={() => {
                    touch('area');
                    setArea(a);
                    setShowAreas(false);
                  }}
                />
              ))}
              {!showAreas && <Chip label="Change…" selected={false} onPress={() => setShowAreas(true)} />}
            </ChipGroup>
          </View>

          <View>
            <Label>When (optional)</Label>
            <ChipGroup>
              {FREE_SLOTS.map((s) => (
                <Chip
                  key={s.id}
                  label={s.label}
                  selected={whenSlot === s.id}
                  onPress={() => {
                    touch('when');
                    setWhenSlot(whenSlot === s.id ? null : s.id);
                  }}
                />
              ))}
            </ChipGroup>
          </View>

          <View>
            <Label>Open for replies for</Label>
            <ChipGroup>
              {TIMERS.map((t) => (
                <Chip key={t.hours} label={t.label} selected={hours === t.hours} onPress={() => setHours(t.hours)} />
              ))}
            </ChipGroup>
            <Text style={styles.hint}>After that, your prompt closes and stops showing to others.</Text>
          </View>
        </>
      )}
      <ErrorText>{error}</ErrorText>
    </Screen>
  );
}

const styles = StyleSheet.create({
  hint: { fontSize: 14, color: colors.muted, marginTop: 8 },
});

import { router, useFocusEffect } from 'expo-router';
import { useCallback, useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';

import { Avatar } from '@/components/Avatar';
import { colors } from '@/components/theme';
import { Button, ErrorText, Screen } from '@/components/ui';
import { useAuth } from '@/lib/auth';
import { CATEGORIES, FREE_SLOTS, label } from '@/lib/options';
import { supabase } from '@/lib/supabase';
import { timeLeft, useNow } from '@/lib/time';
import type { FeedItem, LookingFor } from '@/lib/types';

export default function Home() {
  const { profile, signOut } = useAuth();
  const now = useNow();
  const [mine, setMine] = useState<LookingFor[]>([]);
  const [feed, setFeed] = useState<FeedItem[]>([]);
  const [replyCounts, setReplyCounts] = useState<Record<number, number>>({});
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState('');
  const firstName = profile?.full_name?.split(' ')[0] ?? 'there';

  const load = useCallback(async () => {
    if (!profile) return;
    setError('');
    const [mineRes, feedRes] = await Promise.all([
      supabase
        .from('looking_for')
        .select('*')
        .eq('user_id', profile.id)
        .order('created_at', { ascending: false })
        .limit(10),
      supabase.rpc('looking_for_feed', { p_limit: 30 }),
    ]);
    if (mineRes.error || feedRes.error) setError((mineRes.error ?? feedRes.error)!.message);
    const posts = (mineRes.data as LookingFor[] | null) ?? [];
    setMine(posts);
    setFeed((feedRes.data as FeedItem[] | null) ?? []);
    const counts: Record<number, number> = {};
    await Promise.all(
      posts.map(async (p) => {
        const { data } = await supabase.rpc('looking_for_replies_for', { p_post_id: p.id });
        counts[p.id] = data?.length ?? 0;
      }),
    );
    setReplyCounts(counts);
  }, [profile]);

  useFocusEffect(
    useCallback(() => {
      load();
    }, [load]),
  );

  async function refresh() {
    setRefreshing(true);
    await load();
    setRefreshing(false);
  }

  async function reply(postId: number) {
    const { error: err } = await supabase.from('looking_for_replies').insert({ post_id: postId, user_id: profile!.id });
    if (err) return setError(err.message);
    setFeed(feed.map((f) => (f.post_id === postId ? { ...f, replied: true } : f)));
  }

  async function unreply(postId: number) {
    const { error: err } = await supabase
      .from('looking_for_replies')
      .delete()
      .eq('post_id', postId)
      .eq('user_id', profile!.id);
    if (err) return setError(err.message);
    setFeed(feed.map((f) => (f.post_id === postId ? { ...f, replied: false } : f)));
  }

  const open = (p: LookingFor) => !p.closed_at && new Date(p.expires_at).getTime() > now;

  return (
    <Screen refreshing={refreshing} onRefresh={refresh}>
      <View style={styles.header}>
        <Text style={styles.hi} accessibilityRole="header">
          Hi {firstName}
        </Text>
        <View style={styles.headerLinks}>
          <Pressable accessibilityRole="button" onPress={() => router.push('/edit-profile')} hitSlop={8}>
            <Text style={styles.link}>Profile</Text>
          </Pressable>
          <Pressable accessibilityRole="button" onPress={signOut} hitSlop={8}>
            <Text style={styles.link}>Sign out</Text>
          </Pressable>
        </View>
      </View>

      <Pressable
        accessibilityRole="button"
        onPress={() => router.push('/post/new')}
        style={({ pressed }) => [styles.promptBox, pressed && styles.pressed]}
      >
        <Text style={styles.promptText}>What are you looking for?</Text>
        <Text style={styles.promptHint}>A badminton partner, a flatmate, someone for a gig…</Text>
      </Pressable>

      <ErrorText>{error}</ErrorText>

      {mine.length > 0 && (
        <View style={styles.section}>
          <Text style={styles.sectionTitle}>Your prompts</Text>
          {mine.map((p) => (
            <Pressable
              key={p.id}
              accessibilityRole="button"
              onPress={() => router.push({ pathname: '/post/[id]', params: { id: String(p.id) } })}
              style={({ pressed }) => [styles.card, !open(p) && styles.cardDone, pressed && styles.pressed]}
            >
              <Text style={styles.body}>{p.body}</Text>
              <Text style={styles.meta}>
                {open(p) ? timeLeft(p.expires_at, now) : p.closed_at ? 'Closed' : 'Ended'} ·{' '}
                {replyCounts[p.id] ?? 0} {replyCounts[p.id] === 1 ? 'reply' : 'replies'}
              </Text>
            </Pressable>
          ))}
        </View>
      )}

      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Looking for someone like you</Text>
        {feed.length === 0 ? (
          <Text style={styles.meta}>
            When someone nearby posts a prompt that fits your interests, it shows up here.
          </Text>
        ) : (
          feed.map((f) => (
            <View key={f.post_id} style={styles.card}>
              <View style={styles.person}>
                <Avatar name={f.first_name} photoPath={f.photo_path} size={40} />
                <View style={styles.flex}>
                  <Text style={styles.name}>
                    {f.first_name}
                    {f.age ? `, ${f.age}` : ''}
                  </Text>
                  <Text style={styles.meta}>
                    {[f.area, f.distance_km != null && f.distance_km < 99 ? `${f.distance_km} km` : null]
                      .filter(Boolean)
                      .join(' · ')}
                  </Text>
                </View>
                <Text style={styles.timer}>{timeLeft(f.expires_at, now)}</Text>
              </View>
              <Text style={styles.body}>{f.body}</Text>
              <Text style={styles.meta}>
                {[label(CATEGORIES, f.category), label(FREE_SLOTS, f.when_slot)].filter(Boolean).join(' · ')}
              </Text>
              {f.reasons?.length ? <Text style={styles.why}>Why you: {f.reasons.join(' · ')}</Text> : null}
              {f.replied ? (
                <Button title="You're in. Tap to undo" variant="secondary" onPress={() => unreply(f.post_id)} />
              ) : (
                <Button title="I'm in" onPress={() => reply(f.post_id)} />
              )}
            </View>
          ))
        )}
      </View>
    </Screen>
  );
}

const styles = StyleSheet.create({
  flex: { flex: 1 },
  header: { flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  headerLinks: { flexDirection: 'row', gap: 16 },
  hi: { fontSize: 28, fontWeight: '700', color: colors.text },
  link: { color: colors.accent, fontSize: 15, fontWeight: '600', paddingVertical: 8 },
  promptBox: { backgroundColor: colors.accent, borderRadius: 16, padding: 20, gap: 6 },
  promptText: { color: colors.accentText, fontSize: 20, fontWeight: '700' },
  promptHint: { color: colors.accentText, fontSize: 15, opacity: 0.9 },
  pressed: { opacity: 0.8 },
  section: { gap: 12 },
  sectionTitle: { fontSize: 18, fontWeight: '700', color: colors.text },
  card: { borderWidth: 1, borderColor: colors.border, borderRadius: 16, padding: 16, gap: 10 },
  cardDone: { opacity: 0.6 },
  person: { flexDirection: 'row', alignItems: 'center', gap: 12 },
  name: { fontSize: 16, fontWeight: '600', color: colors.text },
  body: { fontSize: 17, color: colors.text, lineHeight: 23 },
  meta: { fontSize: 14, color: colors.muted },
  why: { fontSize: 14, color: colors.accent },
  timer: { fontSize: 13, color: colors.accent, fontWeight: '600' },
});

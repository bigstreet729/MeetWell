import { router, useLocalSearchParams } from 'expo-router';
import { useCallback, useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';

import { Avatar } from '@/components/Avatar';
import { colors } from '@/components/theme';
import { Button, ErrorText, Loading, Screen } from '@/components/ui';
import { ACTIVITIES, AREAS, CATEGORIES, FREE_SLOTS, label } from '@/lib/options';
import { supabase } from '@/lib/supabase';
import { timeLeft, useNow } from '@/lib/time';
import type { LookingFor, Match, Reply } from '@/lib/types';

// One of my prompts: its timer, who replied, and the best matches.
export default function PromptDetail() {
  const { id } = useLocalSearchParams<{ id: string }>();
  const postId = Number(id);
  const now = useNow();
  const [post, setPost] = useState<LookingFor | null>(null);
  const [matches, setMatches] = useState<Match[]>([]);
  const [replies, setReplies] = useState<Reply[]>([]);
  const [refreshing, setRefreshing] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  const load = useCallback(async () => {
    setError('');
    const [p, m, r] = await Promise.all([
      supabase.from('looking_for').select('*').eq('id', postId).single(),
      supabase.rpc('match_looking_for', { p_post_id: postId, p_limit: 20 }),
      supabase.rpc('looking_for_replies_for', { p_post_id: postId }),
    ]);
    const err = p.error ?? m.error ?? r.error;
    if (err) setError(err.message);
    setPost((p.data as LookingFor | null) ?? null);
    setMatches((m.data as Match[] | null) ?? []);
    setReplies((r.data as Reply[] | null) ?? []);
  }, [postId]);

  useEffect(() => {
    load();
  }, [load]);

  async function refresh() {
    setRefreshing(true);
    await load();
    setRefreshing(false);
  }

  async function close() {
    setBusy(true);
    const { error: err } = await supabase
      .from('looking_for')
      .update({ closed_at: new Date().toISOString() })
      .eq('id', postId);
    setBusy(false);
    if (err) return setError(err.message);
    load();
  }

  if (!post) return error ? <Screen><ErrorText>{error}</ErrorText></Screen> : <Loading />;

  const isOpen = !post.closed_at && new Date(post.expires_at).getTime() > now;
  const details = [
    label(CATEGORIES, post.category),
    ACTIVITIES.find((a) => a.id === post.activity)?.label,
    AREAS.includes(post.area ?? '') ? post.area : null,
    label(FREE_SLOTS, post.when_slot),
  ].filter(Boolean);

  return (
    <Screen
      refreshing={refreshing}
      onRefresh={refresh}
      footer={
        <>
          {isOpen && <Button title="Close this prompt" variant="secondary" onPress={close} loading={busy} />}
          <Button title="Back to home" variant="text" onPress={() => router.back()} />
        </>
      }
    >
      <View style={styles.postCard}>
        <Text style={styles.timer}>{isOpen ? timeLeft(post.expires_at, now) : post.closed_at ? 'Closed' : 'Ended'}</Text>
        <Text style={styles.postBody}>{post.body}</Text>
        <Text style={styles.meta}>{details.join(' · ')}</Text>
      </View>

      <ErrorText>{error}</ErrorText>

      <View style={styles.section}>
        <Text style={styles.sectionTitle} accessibilityRole="header">
          Replies ({replies.length})
        </Text>
        {replies.length === 0 ? (
          <Text style={styles.meta}>
            {isOpen ? 'No replies yet. People nearby can see your prompt until the timer ends.' : 'No one replied.'}
          </Text>
        ) : (
          replies.map((r) => (
            <View key={r.user_id} style={styles.row}>
              <Avatar name={r.first_name} photoPath={r.photo_path} />
              <View style={styles.flex}>
                <Text style={styles.name}>
                  {r.first_name}
                  {r.age ? `, ${r.age}` : ''}
                </Text>
                <Text style={styles.meta}>
                  {r.message}
                  {r.home_area ? ` · ${r.home_area}` : ''}
                </Text>
              </View>
            </View>
          ))
        )}
      </View>

      <View style={styles.section}>
        <Text style={styles.sectionTitle} accessibilityRole="header">
          Best matches ({matches.length})
        </Text>
        {matches.length === 0 ? (
          <Text style={styles.meta}>
            No matches yet. Try naming an activity, or widen how far you'll travel in your profile.
          </Text>
        ) : (
          matches.map((m) => (
            <View key={m.user_id} style={styles.row}>
              <Avatar name={m.first_name} photoPath={m.photo_path} />
              <View style={styles.flex}>
                <Text style={styles.name}>
                  {m.first_name}
                  {m.age ? `, ${m.age}` : ''}
                  {m.home_area ? ` · ${m.home_area}` : ''}
                </Text>
                <Text style={styles.meta}>{m.reasons.join(' · ')}</Text>
              </View>
              <Text style={styles.score}>Score {m.score}</Text>
            </View>
          ))
        )}
      </View>
    </Screen>
  );
}

const styles = StyleSheet.create({
  flex: { flex: 1 },
  postCard: { backgroundColor: colors.accentSoft, borderRadius: 16, padding: 16, gap: 8 },
  timer: { fontSize: 14, color: colors.accent, fontWeight: '700' },
  postBody: { fontSize: 20, color: colors.text, fontWeight: '600', lineHeight: 27 },
  meta: { fontSize: 14, color: colors.muted, lineHeight: 20 },
  section: { gap: 12 },
  sectionTitle: { fontSize: 18, fontWeight: '700', color: colors.text },
  row: { flexDirection: 'row', alignItems: 'center', gap: 12 },
  name: { fontSize: 16, fontWeight: '600', color: colors.text },
  score: { fontSize: 13, color: colors.muted, fontWeight: '600' },
});

import { router, useLocalSearchParams } from 'expo-router';
import { useCallback, useEffect, useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';

import { Avatar } from '@/components/Avatar';
import { colors } from '@/components/theme';
import { Button, ErrorText, Loading, Screen } from '@/components/ui';
import { ACTIVITIES, AREAS, CATEGORIES, FREE_SLOTS, label } from '@/lib/options';
import { supabase } from '@/lib/supabase';
import { timeLeft, useNow } from '@/lib/time';
import type { LookingFor, Reply } from '@/lib/types';

// One of my prompts: its timer, how many people it reached, and who replied.
// The people it matched stay private until they reply.
export default function PromptDetail() {
  const { id } = useLocalSearchParams<{ id: string }>();
  const postId = Number(id);
  const now = useNow();
  const [post, setPost] = useState<LookingFor | null>(null);
  const [reach, setReach] = useState<number | null>(null);
  const [replies, setReplies] = useState<Reply[]>([]);
  const [refreshing, setRefreshing] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  const load = useCallback(async () => {
    setError('');
    const [p, m, r] = await Promise.all([
      supabase.from('looking_for').select('*').eq('id', postId).single(),
      supabase.rpc('looking_for_reach', { p_post_id: postId }),
      supabase.rpc('looking_for_replies_for', { p_post_id: postId }),
    ]);
    const err = p.error ?? m.error ?? r.error;
    if (err) setError(err.message);
    setPost((p.data as LookingFor | null) ?? null);
    setReach(typeof m.data === 'number' ? m.data : null);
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

      {reach != null && (
        <Text style={styles.reach}>
          {reach === 0
            ? 'No one matches this yet. Try naming an activity, or a wider area.'
            : `Shown privately to ${reach} ${reach === 1 ? 'person' : 'people'} who match. You'll see someone here only if they reply.`}
        </Text>
      )}

      <ErrorText>{error}</ErrorText>

      <View style={styles.section}>
        <Text style={styles.sectionTitle} accessibilityRole="header">
          Replies ({replies.length})
        </Text>
        {replies.length === 0 ? (
          <Text style={styles.meta}>
            {isOpen ? 'No replies yet. People who match can reply until the timer ends.' : 'No one replied.'}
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
  reach: { fontSize: 15, color: colors.text, lineHeight: 21 },
});

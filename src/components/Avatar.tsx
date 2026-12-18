import { useEffect, useState } from 'react';
import { Image, StyleSheet, Text, View } from 'react-native';

import { supabase } from '@/lib/supabase';
import { colors } from './theme';

// A round profile photo, or the person's initial when there is none.
export function Avatar({ name, photoPath, size = 44 }: { name: string; photoPath?: string | null; size?: number }) {
  const [uri, setUri] = useState<string | null>(null);

  useEffect(() => {
    let active = true;
    setUri(null);
    if (photoPath) {
      supabase.storage
        .from('avatars')
        .createSignedUrl(photoPath, 3600)
        .then(({ data }) => active && setUri(data?.signedUrl ?? null));
    }
    return () => {
      active = false;
    };
  }, [photoPath]);

  const box = { width: size, height: size, borderRadius: size / 2 };
  if (uri) return <Image source={{ uri }} style={box} accessibilityLabel={`${name}'s photo`} />;
  return (
    <View style={[box, styles.empty]} accessibilityLabel={name}>
      <Text style={[styles.initial, { fontSize: size * 0.4 }]}>{name.slice(0, 1).toUpperCase()}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  empty: { backgroundColor: colors.accentSoft, alignItems: 'center', justifyContent: 'center' },
  initial: { color: colors.accent, fontWeight: '700' },
});

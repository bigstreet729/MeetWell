import { router } from 'expo-router';
import { StyleSheet, Text, View } from 'react-native';

import { colors } from '@/components/theme';
import { Button, Screen, Title } from '@/components/ui';
import { useAuth } from '@/lib/auth';

// Home: a placeholder until Looking for posts are built.
export default function Home() {
  const { profile, signOut } = useAuth();
  const firstName = profile?.full_name?.split(' ')[0] ?? 'there';

  return (
    <Screen footer={<Button title="Sign out" variant="text" onPress={signOut} />}>
      <Title subtitle="Your profile is saved. Posting a Looking for comes next.">Hi {firstName}</Title>
      <View style={styles.card}>
        <Text style={styles.cardLabel}>Home area</Text>
        <Text style={styles.cardValue}>{profile?.home_area ?? 'Not set'}</Text>
        <Text style={styles.cardLabel}>Travels up to</Text>
        <Text style={styles.cardValue}>{profile?.travel_km ? `${profile.travel_km} km` : 'Not set'}</Text>
      </View>
      <Button title="Edit my profile" variant="secondary" onPress={() => router.push('/edit-profile')} />
    </Screen>
  );
}

const styles = StyleSheet.create({
  card: { borderWidth: 1, borderColor: colors.border, borderRadius: 16, padding: 16, gap: 4 },
  cardLabel: { fontSize: 13, color: colors.muted },
  cardValue: { fontSize: 17, color: colors.text, marginBottom: 8 },
});

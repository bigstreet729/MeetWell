import { useState } from 'react';
import { StyleSheet, Text, View } from 'react-native';

import { colors } from '@/components/theme';
import { Button, ErrorText, Field, Progress, Screen, Title } from '@/components/ui';
import { isSupabaseConfigured, supabase } from '@/lib/supabase';

// Sign-up screen 1 of 7: verify your phone with a one-time code.
export default function SignIn() {
  const [phone, setPhone] = useState('');
  const [code, setCode] = useState('');
  const [sentTo, setSentTo] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  const digits = phone.replace(/\D/g, '');
  const validPhone = /^[6-9]\d{9}$/.test(digits);

  async function sendCode() {
    setError('');
    setBusy(true);
    const full = `+91${digits}`;
    const { error: err } = await supabase.auth.signInWithOtp({ phone: full });
    setBusy(false);
    if (err) return setError(err.message);
    setSentTo(full);
    setCode('');
  }

  async function verify() {
    if (!sentTo) return;
    setError('');
    setBusy(true);
    const { error: err } = await supabase.auth.verifyOtp({ phone: sentTo, token: code, type: 'sms' });
    setBusy(false);
    if (err) setError(err.message);
    // On success the app moves on to the next screen by itself.
  }

  if (!isSupabaseConfigured) {
    return (
      <Screen>
        <Title subtitle="Add EXPO_PUBLIC_SUPABASE_URL and EXPO_PUBLIC_SUPABASE_KEY to the .env file, then restart the app.">
          Almost there
        </Title>
      </Screen>
    );
  }

  return (
    <Screen
      footer={
        sentTo ? (
          <>
            <Button title="Verify" onPress={verify} disabled={code.length !== 6} loading={busy} />
            <Button title="Use a different number" variant="text" onPress={() => setSentTo(null)} />
          </>
        ) : (
          <Button title="Send code" onPress={sendCode} disabled={!validPhone} loading={busy} />
        )
      }
    >
      <Progress step={1} total={7} />
      <Text style={styles.brand}>Lookingfor</Text>
      {sentTo ? (
        <>
          <Title subtitle={`We sent a 6-digit code to ${sentTo}.`}>Enter the code</Title>
          <Field
            label="Code"
            value={code}
            onChangeText={(t) => setCode(t.replace(/\D/g, '').slice(0, 6))}
            keyboardType="number-pad"
            textContentType="oneTimeCode"
            autoComplete="sms-otp"
            placeholder="123456"
            autoFocus
          />
          <Button title="Resend code" variant="text" onPress={sendCode} disabled={busy} />
        </>
      ) : (
        <>
          <Title subtitle="Find people near you to play, hang out or get help with. We'll text you a code to check it's you.">
            What's your number?
          </Title>
          <View style={styles.phoneRow}>
            <Text style={styles.prefix}>+91</Text>
            <View style={styles.flex}>
              <Field
                label="Mobile number"
                value={phone}
                onChangeText={setPhone}
                keyboardType="phone-pad"
                textContentType="telephoneNumber"
                autoComplete="tel"
                placeholder="98765 43210"
                maxLength={12}
              />
            </View>
          </View>
        </>
      )}
      <ErrorText>{error}</ErrorText>
    </Screen>
  );
}

const styles = StyleSheet.create({
  brand: { fontSize: 18, fontWeight: '700', color: colors.accent },
  phoneRow: { flexDirection: 'row', alignItems: 'flex-end', gap: 10 },
  prefix: { fontSize: 17, color: colors.text, paddingBottom: 14 },
  flex: { flex: 1 },
});

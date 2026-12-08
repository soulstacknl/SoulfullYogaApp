import { router, useLocalSearchParams } from 'expo-router';
import { StyleSheet, Text, View } from 'react-native';

import CustomerLessons from '@/components/CustomerLessons';
import ScreenHeader from '@/components/ScreenHeader';
import { colors, fonts } from '@/constants/theme';
import { useUsers } from '@/contexts/UsersContext';

// Admin: one customer's lessons, exactly as the customer sees them under Mijn lessen
// (planned, waiting list, taken, cancelled, strips added or removed). Read only.
export default function KlantLessenScreen() {
  const { klant } = useLocalSearchParams<{ klant?: string }>();
  const { users } = useUsers();
  const customer = users.find((u) => u.id === klant);

  if (!customer) {
    return (
      <View style={styles.container}>
        <ScreenHeader backLabel="Klanten" onBack={() => router.back()} title="Lessen" subtitle="" />
        <Text style={styles.empty}>Klant niet gevonden.</Text>
      </View>
    );
  }
  return (
    <CustomerLessons
      user={customer}
      eyebrow="Lessen van"
      title={customer.name}
      backLabel="Klanten"
      onBack={() => router.back()}
      readOnly
    />
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: colors.ivory },
  empty: { fontFamily: fonts.body, fontSize: 14, color: colors.mutedText, textAlign: 'center', marginTop: 24 },
});

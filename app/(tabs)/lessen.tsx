import CustomerLessons from '@/components/CustomerLessons';
import LoginPrompt from '@/components/LoginPrompt';
import { useCurrentUser } from '@/contexts/UsersContext';

// Mijn lessen: the customer's own planning and history (components/CustomerLessons).
export default function MijnLessenScreen() {
  const user = useCurrentUser();
  if (!user) {
    return (
      <LoginPrompt title="Mijn lessen" subtitle="Je planning en geschiedenis" text="Log in om te zien voor welke lessen je bent ingepland." />
    );
  }
  return <CustomerLessons user={user} title="Mijn lessen" />;
}

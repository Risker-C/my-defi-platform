import { StatusBar } from 'expo-status-bar';
import { StyleSheet, Text, View, Pressable } from 'react-native';
import { connectMobileWallet } from '@solana-client/mobile';

export default function App() {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>Solana DeFi Starter (Mobile)</Text>
      <Pressable style={styles.btn} onPress={() => connectMobileWallet()}>
        <Text style={styles.btnText}>TODO: Connect Wallet (MWA)</Text>
      </Pressable>
      <StatusBar style="auto" />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, alignItems: 'center', justifyContent: 'center', padding: 24 },
  title: { fontSize: 20, fontWeight: 'bold', marginBottom: 12 },
  btn: { paddingHorizontal: 16, paddingVertical: 10, borderRadius: 8, backgroundColor: '#111827' },
  btnText: { color: 'white' }
});

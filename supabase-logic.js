// Configuração inicial do cliente
const SUPABASE_URL = 'https://seu-projeto-id.supabase.co'; 
const SUPABASE_ANON_KEY = 'sua-chave-anon-publica-aqui'; 
const supabaseClient = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

const DojoApp = {
    client: supabaseClient,

    // Autenticação
    async signIn(email, password) {
        const { data, error } = await supabaseClient.auth.signInWithPassword({ email, password });
        if (error) throw error;
        return data;
    },

    async signUp(email, password, fullName) {
        const { data, error } = await supabaseClient.auth.signUp({
            email,
            password,
            options: {
                data: { full_name: fullName }
            }
        });
        if (error) throw error;
        return data;
    },

    async signOut() {
        await supabaseClient.auth.signOut();
        window.location.reload();
    },

    // Buscar Perfil do Usuário Atual
    async getMyProfile() {
        const { data: { user } } = await supabaseClient.auth.getUser();
        if (!user) return null;
        
        const { data, error } = await supabaseClient
            .from('profiles')
            .select('*, organizations(name)')
            .eq('id', user.id)
            .single();
        return data;
    },

    // Busca de Alunos (Para Admin)
    async getAlunos() {
        const { data, error } = await supabaseClient
            .from('profiles')
            .select('*')
            .order('full_name', { ascending: true });
        if (error) throw error;
        return data;
    },

    // Atualizar Mensalidade
    async updatePayment(studentId, status) {
        const { error } = await supabaseClient
            .from('profiles')
            .update({ payment_status: status })
            .eq('id', studentId);
        if (error) throw error;
    }
};

// Exportar para uso no Alpine.js
window.DojoApp = DojoApp;
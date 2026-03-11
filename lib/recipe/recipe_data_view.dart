class RecipeData {
  // ==========================================
  // MASTER DATA BAHAN (50 INGREDIENTS)
  // ==========================================
  static final List<Map<String, String>> allIngredients = [
    // --- Bumbu Dasar & Karbo (20) ---
    {"name": "Bawang Merah", "img": "🧅", "cat": "Bumbu Dasar"},
    {"name": "Bawang Putih", "img": "🧄", "cat": "Bumbu Dasar"},
    {"name": "Garam", "img": "🧂", "cat": "Bumbu Dasar"},
    {"name": "Gula", "img": "🍬", "cat": "Bumbu Dasar"},
    {"name": "Minyak", "img": "🍶", "cat": "Bumbu Dasar"},
    {"name": "Tepung Terigu", "img": "🥡", "cat": "Bumbu Dasar"},
    {"name": "Kecap Manis", "img": "🫗", "cat": "Bumbu Dasar"},
    {"name": "Saus Sambal", "img": "🌶️", "cat": "Bumbu Dasar"},
    {"name": "Saus Tiram", "img": "🦪", "cat": "Bumbu Dasar"},
    {"name": "Merica", "img": "⚫", "cat": "Bumbu Dasar"},
    {"name": "Jahe", "img": "🫚", "cat": "Bumbu Dasar"},
    {"name": "Kunyit", "img": "🟡", "cat": "Bumbu Dasar"},
    {"name": "Serai", "img": "🌿", "cat": "Bumbu Dasar"},
    {"name": "Daun Jeruk", "img": "🍃", "cat": "Bumbu Dasar"},
    {"name": "Kaldu Jamur", "img": "🍄", "cat": "Bumbu Dasar"},
    {"name": "Margarin", "img": "🧈", "cat": "Bumbu Dasar"},
    {"name": "Santan", "img": "🥥", "cat": "Bumbu Dasar"},
    {"name": "Air", "img": "💧", "cat": "Bumbu Dasar"},
    {"name": "Mie Instan", "img": "🍜", "cat": "Bumbu Dasar"},
    {"name": "Nasi Putih", "img": "🍚", "cat": "Bumbu Dasar"},

    // --- Sayur (15) ---
    {"name": "Sawi Hijau", "img": "🥬", "cat": "Sayur"},
    {"name": "Wortel", "img": "🥕", "cat": "Sayur"},
    {"name": "Bayam", "img": "🌿", "cat": "Sayur"},
    {"name": "Jagung", "img": "🌽", "cat": "Sayur"},
    {"name": "Kubis", "img": "🥗", "cat": "Sayur"},
    {"name": "Brokoli", "img": "🥦", "cat": "Sayur"},
    {"name": "Kangkung", "img": "🥬", "cat": "Sayur"},
    {"name": "Buncis", "img": "🫛", "cat": "Sayur"},
    {"name": "Tomat", "img": "🍅", "cat": "Sayur"},
    {"name": "Kentang", "img": "🥔", "cat": "Sayur"},
    {"name": "Daun Bawang", "img": "🧅", "cat": "Sayur"},
    {"name": "Jamur Kancing", "img": "🍄", "cat": "Sayur"},
    {"name": "Terong", "img": "🍆", "cat": "Sayur"},
    {"name": "Tauge", "img": "🌱", "cat": "Sayur"},
    {"name": "Cabai Merah", "img": "🌶️", "cat": "Sayur"},

    // --- Protein (15) ---
    {"name": "Telur Ayam", "img": "🥚", "cat": "Protein"},
    {"name": "Ayam Fillet", "img": "🍗", "cat": "Protein"},
    {"name": "Daging Sapi", "img": "🥩", "cat": "Protein"},
    {"name": "Ikan Salmon", "img": "🐟", "cat": "Protein"},
    {"name": "Sosis", "img": "🌭", "cat": "Protein"},
    {"name": "Tahu", "img": "🟨", "cat": "Protein"},
    {"name": "Tempe", "img": "🟫", "cat": "Protein"},
    {"name": "Udang", "img": "🦐", "cat": "Protein"},
    {"name": "Cumi", "img": "🦑", "cat": "Protein"},
    {"name": "Ikan Tuna", "img": "🐟", "cat": "Protein"},
    {"name": "Bakso Sapi", "img": "🧆", "cat": "Protein"},
    {"name": "Keju", "img": "🧀", "cat": "Protein"},
    {"name": "Telur Puyuh", "img": "🥚", "cat": "Protein"},
    {"name": "Ikan Teri", "img": "🐟", "cat": "Protein"},
    {"name": "Daging Kambing", "img": "🍖", "cat": "Protein"},
  ];

  // ==========================================
  // MASTER DATA RESEP (30 RECIPES)
  // ==========================================
 static final List<Map<String, dynamic>> allRecipes = [
    
    // ---------------- LEVEL 1 (Pemula Kosan) ----------------
    {
      "id": 1, "name": "Orak Arik Telur", "lv": 1, "img": "https://images.unsplash.com/photo-1525351484163-7529414344d8?w=500&q=80", "time": "5 Menit", "xp": 50,
      "desc": "Menu legendaris pejuang akhir bulan.",
      "ingredients": ["Telur Ayam", "Bawang Putih", "Garam"],
      "steps": ["Pecahkan telur.", "Tumis bawang putih.", "Orak-arik telur dan tambah garam."]
    },
    {
      "id": 2, "name": "Telur Ceplok Kecap", "lv": 1, "img": "https://images.unsplash.com/photo-1510627489930-0c1b0ba84701?w=500&q=80", "time": "5 Menit", "xp": 50,
      "desc": "Sarapan instan bergizi.",
      "ingredients": ["Telur Ayam", "Kecap Manis", "Minyak"],
      "steps": ["Panaskan minyak.", "Goreng telur ceplok.", "Tuang kecap manis di atasnya."]
    },
    {
      "id": 3, "name": "Tahu Goreng Krispi", "lv": 1, "img": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80", "time": "10 Menit", "xp": 60,
      "desc": "Cemilan gurih pendamping nasi.",
      "ingredients": ["Tahu", "Garam", "Minyak"],
      "steps": ["Potong tahu kotak-kotak.", "Rendam dengan air garam.", "Goreng hingga krispi."]
    },
    {
      "id": 4, "name": "Indomie Rebus Sawi", "lv": 1, "img": "https://images.unsplash.com/photo-1569562211093-4ed0d0758f12?w=500&q=80", "time": "10 Menit", "xp": 70,
      "desc": "Mie instan naik kelas.",
      "ingredients": ["Mie Instan", "Telur Ayam", "Sawi Hijau"],
      "steps": ["Rebus air hingga mendidih.", "Masukan mie dan sawi hijau.", "Masukan telur dan bumbu."]
    },
    {
      "id": 5, "name": "Tumis Kangkung", "lv": 1, "img": "https://images.unsplash.com/photo-1707270686208-5d1fc168dd7b?w=500&q=80", "time": "15 Menit", "xp": 80,
      "desc": "Sayur andalan warteg.",
      "ingredients": ["Kangkung", "Bawang Putih", "Saus Tiram"],
      "steps": ["Iris bawang putih.", "Tumis hingga harum.", "Masukan kangkung dan saus tiram."]
    },
    {
      "id": 6, "name": "Nasi Gila Anak Kos", "lv": 1, "img": "https://images.unsplash.com/photo-1680674774705-90b4904b3a7f?q=80&w=2340&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D", "time": "15 Menit", "xp": 90,
      "desc": "Campur semua yang ada.",
      "ingredients": ["Nasi Putih", "Sosis", "Telur Ayam"],
      "steps": ["Goreng sosis matang.", "Orak-arik telur.", "Campurkan ke nasi putih."]
    },

    // ---------------- LEVEL 2 (Koki Rumahan) ----------------
    {
      "id": 7, "name": "Ayam Goreng Garam", "lv": 2, "img": "https://images.unsplash.com/photo-1613360734521-adef8a377347?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8YXlhbSUyMGdvcmVuZ3xlbnwwfHwwfHx8Mg%3D%3D", "time": "20 Menit", "xp": 120,
      "desc": "Ayam gurih tanpa bumbu ribet.",
      "ingredients": ["Ayam Fillet", "Garam", "Bawang Putih"],
      "steps": ["Balur ayam dengan bawang putih halus & garam.", "Diamkan 5 menit.", "Goreng matang."]
    },
    {
      "id": 8, "name": "Sosis Bakar Kecap", "lv": 2, "img": "https://images.unsplash.com/photo-1513115044-a6991ee01d00?w=500&q=80", "time": "15 Menit", "xp": 130,
      "desc": "Jajanan SD versi premium.",
      "ingredients": ["Sosis", "Kecap Manis", "Margarin"],
      "steps": ["Kerat-kerat sosis.", "Panaskan margarin di teflon.", "Panggang sosis dengan olesan kecap."]
    },
    {
      "id": 9, "name": "Bakso Mercon", "lv": 2, "img": "https://images.unsplash.com/photo-1541518763531-4e7992254604?w=500&q=80", "time": "20 Menit", "xp": 140,
      "desc": "Pedasnya bikin melek.",
      "ingredients": ["Bakso Sapi", "Cabai Merah", "Bawang Merah"],
      "steps": ["Rebus bakso sebentar.", "Haluskan cabai dan bawang merah.", "Tumis bumbu, masukan bakso."]
    },
    {
      "id": 10, "name": "Sop Wortel Kentang", "lv": 2, "img": "https://images.unsplash.com/photo-1547592166-23ac45744acd?w=500&q=80", "time": "25 Menit", "xp": 150,
      "desc": "Hangat dan menyehatkan tubuh.",
      "ingredients": ["Wortel", "Kentang", "Bawang Putih"],
      "steps": ["Rebus air dan masukan bawang putih geprek.", "Masukan potongan wortel dan kentang.", "Tunggu hingga empuk."]
    },
    {
      "id": 11, "name": "Telur Dadar Padang", "lv": 2, "img": "https://images.unsplash.com/photo-1494597564530-871f2b93ac55?w=500&q=80", "time": "15 Menit", "xp": 160,
      "desc": "Tebal, gurih, dan mengenyangkan.",
      "ingredients": ["Telur Ayam", "Daun Bawang", "Tepung Terigu"],
      "steps": ["Kocok telur dengan irisan daun bawang.", "Tambahkan 1 sendok tepung terigu.", "Goreng dengan minyak banyak."]
    },
    {
      "id": 12, "name": "Tempe Mendoan", "lv": 2, "img": "https://images.unsplash.com/photo-1582381046524-78c6e2ff4f2a?w=500&q=80", "time": "20 Menit", "xp": 170,
      "desc": "Gorengan wajib saat hujan.",
      "ingredients": ["Tempe", "Tepung Terigu", "Daun Bawang"],
      "steps": ["Buat adonan tepung cair dan daun bawang.", "Celupkan tempe iris tipis.", "Goreng setengah matang."]
    },

    // ---------------- LEVEL 3 (Ahli Wajan) ----------------
    {
      "id": 13, "name": "Ayam Kecap Pedas", "lv": 3, "img": "https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=500&q=80", "time": "30 Menit", "xp": 250,
      "desc": "Manis, gurih, pedas meresap.",
      "ingredients": ["Ayam Fillet", "Kecap Manis", "Cabai Merah"],
      "steps": ["Goreng ayam setengah matang.", "Tumis cabai.", "Masukan ayam dan kecap manis, masak hingga meresap."]
    },
    {
      "id": 14, "name": "Cumi Saus Tiram", "lv": 3, "img": "https://images.unsplash.com/photo-1534080564607-6e792080f493?w=500&q=80", "time": "20 Menit", "xp": 260,
      "desc": "Seafood ala restoran bintang lima.",
      "ingredients": ["Cumi", "Saus Tiram", "Bawang Putih"],
      "steps": ["Bersihkan dan potong cumi.", "Tumis bawang putih.", "Masukan cumi dan saus tiram, masak cepat."]
    },
    {
      "id": 15, "name": "Capcay Sayur Bakso", "lv": 3, "img": "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80", "time": "25 Menit", "xp": 270,
      "desc": "Vitamin lengkap dalam satu piring.",
      "ingredients": ["Wortel", "Brokoli", "Bakso Sapi"],
      "steps": ["Potong semua bahan.", "Tumis bumbu dasar.", "Masukan wortel, brokoli, lalu bakso, tambahkan air sedikit."]
    },
    {
      "id": 16, "name": "Udang Goreng Tepung", "lv": 3, "img": "https://images.unsplash.com/photo-1559737558-2f5a35f4523b?w=500&q=80", "time": "25 Menit", "xp": 280,
      "desc": "Kriuk di luar, manis di dalam.",
      "ingredients": ["Udang", "Tepung Terigu", "Minyak"],
      "steps": ["Kupas udang.", "Balur ke adonan tepung basah lalu kering.", "Goreng *deep fry* hingga keemasan."]
    },
    {
      "id": 17, "name": "Nasi Goreng Seafood", "lv": 3, "img": "https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500&q=80", "time": "20 Menit", "xp": 290,
      "desc": "Aroma laut dipadu nasi goreng rempah.",
      "ingredients": ["Nasi Putih", "Udang", "Cumi"],
      "steps": ["Tumis udang dan cumi matang.", "Masukan nasi putih.", "Aduk rata bersama bumbu nasi goreng."]
    },
    {
      "id": 18, "name": "Tumis Jamur Sosis", "lv": 3, "img": "https://images.unsplash.com/photo-1432139509613-5c4255815697?w=500&q=80", "time": "15 Menit", "xp": 300,
      "desc": "Perpaduan kenyal jamur dan gurih sosis.",
      "ingredients": ["Jamur Kancing", "Sosis", "Bawang Putih"],
      "steps": ["Iris jamur dan sosis.", "Tumis bawang putih.", "Masukan jamur dan sosis, beri sedikit air kaldu."]
    },

    // ---------------- LEVEL 4 (Sous Chef) ----------------
    {
      "id": 19, "name": "Sapi Lada Hitam", "lv": 4, "img": "https://images.unsplash.com/photo-1534939561122-310064506847?w=500&q=80", "time": "40 Menit", "xp": 450,
      "desc": "Daging empuk dengan sengatan lada.",
      "ingredients": ["Daging Sapi", "Merica", "Bawang Merah"],
      "steps": ["Iris tipis daging sapi.", "Marinasi dengan merica dan bumbu.", "Tumis daging dengan irisan bawang merah besar."]
    },
    {
      "id": 20, "name": "Salmon Panggang", "lv": 4, "img": "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500&q=80", "time": "20 Menit", "xp": 480,
      "desc": "Masakan *fine dining* di rumah.",
      "ingredients": ["Ikan Salmon", "Garam", "Margarin"],
      "steps": ["Taburi salmon dengan garam.", "Panaskan teflon dengan margarin.", "Panggang *skin-side down* hingga *crispy*."]
    },
    {
      "id": 21, "name": "Opor Ayam", "lv": 4, "img": "https://images.unsplash.com/photo-1541832676-9b763b0239ab?w=500&q=80", "time": "50 Menit", "xp": 500,
      "desc": "Sajian wajib di hari raya.",
      "ingredients": ["Ayam Fillet", "Santan", "Kunyit"],
      "steps": ["Haluskan bumbu kuning (kunyit dkk).", "Tumis bumbu matang.", "Masukan ayam dan tuang santan, rebus lama."]
    },
    {
      "id": 22, "name": "Kari Kentang Telur", "lv": 4, "img": "https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=500&q=80", "time": "45 Menit", "xp": 520,
      "desc": "Kuah kental kaya rempah.",
      "ingredients": ["Kentang", "Telur Puyuh", "Santan"],
      "steps": ["Rebus telur puyuh dan kupas.", "Tumis bumbu kari.", "Masukan santan, kentang dadu, dan telur."]
    },
    {
      "id": 23, "name": "Ikan Tuna Sambal Matah", "lv": 4, "img": "https://images.unsplash.com/photo-1534604973900-c41ab4c5d010?w=500&q=80", "time": "30 Menit", "xp": 550,
      "desc": "Khas Bali yang bikin nagih.",
      "ingredients": ["Ikan Tuna", "Bawang Merah", "Cabai Merah"],
      "steps": ["Goreng ikan tuna hingga matang.", "Iris tipis mentah bawang merah dan cabai.", "Siram irisan dengan minyak panas, tuang ke atas tuna."]
    },
    {
      "id": 24, "name": "Brokoli Cah Sapi", "lv": 4, "img": "https://images.unsplash.com/photo-1512058560366-cd2427ff5961?w=500&q=80", "time": "30 Menit", "xp": 580,
      "desc": "Gaya chinese food otentik.",
      "ingredients": ["Brokoli", "Daging Sapi", "Saus Tiram"],
      "steps": ["Rebus brokoli setengah matang.", "Tumis daging sapi iris cepat.", "Masukan brokoli dan siram saus tiram."]
    },

    // ---------------- LEVEL 5 (Master Chef) ----------------
    {
      "id": 25, "name": "Beef Steak Sederhana", "lv": 5, "img": "https://images.unsplash.com/photo-1546241072-48010ad2862c?w=500&q=80", "time": "30 Menit", "xp": 800,
      "desc": "Tingkat kematangan medium rare sempurna.",
      "ingredients": ["Daging Sapi", "Kentang", "Margarin"],
      "steps": ["Keringkan permukaan daging.", "Panggang di teflon super panas dengan margarin.", "Sajikan dengan kentang rebus/goreng."]
    },
    {
      "id": 26, "name": "Gulai Kambing", "lv": 5, "img": "https://images.unsplash.com/photo-1603360946369-dc9bb6258143?w=500&q=80", "time": "90 Menit", "xp": 850,
      "desc": "Daging empuk lepas dari tulang.",
      "ingredients": ["Daging Kambing", "Santan", "Kunyit"],
      "steps": ["Presto daging kambing agar empuk.", "Tumis bumbu gulai (kunyit dkk).", "Masak daging bersama santan berbumbu dengan api kecil."]
    },
    {
      "id": 27, "name": "Sushi Roll Lokal", "lv": 5, "img": "https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500&q=80", "time": "45 Menit", "xp": 900, "desc": "Gulungan seni dari Jepang.",
      "ingredients": ["Nasi Putih", "Ikan Salmon", "Sosis"],
      "steps": ["Siapkan nasi pulen.", "Pipihkan di atas nori (rumput laut).", "Isi dengan salmon dan sosis panjang, lalu gulung padat."]
    },
    {
      "id": 28, "name": "Udang Bakar Madu", "lv": 5, "img": "https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=500&q=80", "time": "35 Menit", "xp": 950,
      "desc": "Karamelisasi madu dan sari laut.",
      "ingredients": ["Udang", "Gula", "Margarin"],
      "steps": ["Belah punggung udang besar.", "Marinasi dengan cairan gula/madu dan margarin.", "Bakar di atas bara/teflon hingga karamelisasi."]
    },
    {
      "id": 29, "name": "Tongseng Sapi", "lv": 5, "img": "https://images.unsplash.com/photo-1624300627238-d69866ad5023?w=500&q=80", "time": "60 Menit", "xp": 1000,
      "desc": "Kuah gulai dengan manisnya kecap.",
      "ingredients": ["Daging Sapi", "Kubis", "Kecap Manis"],
      "steps": ["Rebus daging sapi bumbu gulai.", "Siapkan irisan kubis dan cabai.", "Masak daging dengan kecap manis dan kubis sesaat sebelum diangkat."]
    },
    {
      "id": 30, "name": "Nasi Biryani Sultan", "lv": 5, "img": "https://images.unsplash.com/photo-1563379091339-03b21bc4a4f8?w=500&q=80", "time": "90 Menit", "xp": 1200,
      "desc": "Aroma rempah timur tengah otentik.",
      "ingredients": ["Nasi Putih", "Daging Kambing", "Jahe"],
      "steps": ["Masak daging kambing dengan jahe dan rempah kering.", "Campurkan kaldu kambing untuk menanak nasi.", "Susun berlapis nasi dan daging, kukus hingga wangi."]
    }
  ];
}
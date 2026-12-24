import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
            SkinCatalogView()
                .tabItem { Label("Skins", systemImage: "sparkles") }
            PackagesView()
                .tabItem { Label("Packages", systemImage: "square.stack.3d.up.fill") }
            ScriptView()
                .tabItem { Label("Script", systemImage: "slider.horizontal.3") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .tint(.cyan)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("CHET SKIN MANAGER")
                            .font(.system(size: 27, weight: .black, design: .rounded))
                        Text("Your skin library, in one place.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 12)

                    HStack(spacing: 12) {
                        StatCard(title: "SKINS", value: "05", icon: "sparkles")
                        StatCard(title: "PACKAGES", value: "00", icon: "shippingbox")
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("QUICK ACCESS").font(.headline)
                        NavigationLink(destination: SkinCatalogView()) {
                            FeatureRow(icon: "magnifyingglass", title: "Explore skins", subtitle: "Search the catalog")
                        }
                        NavigationLink(destination: PackagesView()) {
                            FeatureRow(icon: "square.stack.3d.up", title: "Manage packages", subtitle: "View local package entries")
                        }
                    }
                    .buttonStyle(.plain)

                    Text("Preview catalog content is sample data. Add your own permitted artwork and metadata.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.top, 8)
                }
                .padding()
            }
            .background(Color.black.ignoresSafeArea())
            .navigationBarHidden(true)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon).font(.title2).foregroundStyle(.cyan)
            Text(value).font(.system(size: 28, weight: .bold))
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 18))
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let subtitle: String
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.title2).foregroundStyle(.cyan)
                .frame(width: 44, height: 44)
                .background(Color.cyan.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).fontWeight(.semibold)
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 16))
    }
}

struct SkinCatalogView: View {
    @State private var query = ""
    private var filtered: [Skin] {
        sampleSkins.filter { query.isEmpty || $0.hero.localizedCaseInsensitiveContains(query) || $0.name.localizedCaseInsensitiveContains(query) }
    }
    var body: some View {
        NavigationStack {
            List(filtered) { skin in
                NavigationLink(destination: SkinDetailView(skin: skin)) {
                    HStack(spacing: 12) {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(colors: [.blue.opacity(0.55), .purple.opacity(0.35)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 58, height: 58)
                            .overlay(Image(systemName: "person.crop.square").font(.title2))
                        VStack(alignment: .leading, spacing: 4) {
                            Text(skin.name).fontWeight(.semibold)
                            Text(skin.hero).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text(skin.rarity.uppercased()).font(.system(size: 9, weight: .bold)).foregroundStyle(.cyan)
                    }
                    .padding(.vertical, 4)
                }
                .listRowBackground(Color.white.opacity(0.045))
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("Skin Catalog")
            .searchable(text: $query, prompt: "Search hero or skin")
        }
    }
}

struct SkinDetailView: View {
    let skin: Skin
    var body: some View {
        VStack(spacing: 18) {
            RoundedRectangle(cornerRadius: 24)
                .fill(LinearGradient(colors: [.blue.opacity(0.5), .purple.opacity(0.25), .black], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(height: 300)
                .overlay {
                    VStack(spacing: 12) {
                        Image(systemName: "person.crop.square").font(.system(size: 72))
                        Text("PREVIEW PLACEHOLDER").font(.caption.weight(.bold)).tracking(2)
                    }.foregroundStyle(.white.opacity(0.8))
                }
            Text(skin.name).font(.title.bold())
            Text("\(skin.hero) • \(skin.rarity)").foregroundStyle(.secondary)
            Text("Add authorized preview artwork to the Assets catalog to display it here.")
                .font(.footnote).multilineTextAlignment(.center).foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Skin Preview")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PackagesView: View {
    @State private var packages: [SkinPackage] = [
        .init(name: "Sample Skin Pack", version: "1.0", size: "—", isInstalled: false)
    ]
    var body: some View {
        NavigationStack {
            List {
                Section("LOCAL PACKAGES") {
                    ForEach(packages.indices, id: \.self) { index in
                        HStack {
                            Image(systemName: "shippingbox.fill").foregroundStyle(.cyan)
                            VStack(alignment: .leading) {
                                Text(packages[index].name).fontWeight(.semibold)
                                Text("Version \(packages[index].version) • \(packages[index].size)")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(packages[index].isInstalled ? "Added" : "Local only")
                                .font(.caption2).foregroundStyle(.secondary)
                        }
                    }
                }
                Section {
                    Text("This starter manages app-side package records only. It does not install or alter game resources.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("Packages")
        }
    }
}

struct ScriptView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Image(systemName: "slider.horizontal.3").font(.system(size: 42)).foregroundStyle(.cyan)
                Text("Script Dashboard").font(.title.bold())
                Text("A safe control panel placeholder for app preferences and status.")
                    .foregroundStyle(.secondary)
                Label("No game injection or gameplay automation", systemImage: "checkmark.shield")
                    .font(.subheadline).foregroundStyle(.green)
                Text("Future controls can manage local app features, package metadata, and preview settings.")
                    .font(.footnote).foregroundStyle(.secondary)
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Dashboard")
        }
    }
}

struct SettingsView: View {
    @AppStorage("notificationsEnabled") private var notificationsEnabled = false
    @AppStorage("compactCards") private var compactCards = false
    var body: some View {
        NavigationStack {
            Form {
                Section("PREFERENCES") {
                    Toggle("Notifications", isOn: $notificationsEnabled)
                    Toggle("Compact cards", isOn: $compactCards)
                }
                Section("ABOUT") {
                    LabeledContent("App", value: "CHET SKIN MANAGER")
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Platform", value: "iOS")
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("Settings")
        }
    }
}

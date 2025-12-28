import Foundation

// =================================================================
// 🎨 GENERADOR DE IDENTIDAD VISUAL: ELEUSIS ÍCONO (SVG PURO)
// =================================================================

let fileManager = FileManager.default
guard let docURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else { fatalError() }
let repoURL = docURL.appendingPathComponent("ELEUSIS_SISTEMA/REPOSITORIO-1")
let assetsURL = repoURL.appendingPathComponent("docs/assets")

// 1. DISEÑO DEL LOGO (CÓDIGO SVG)
// Concepto: Casa (Patrimonio) + Nodos (Red) + Color Institucional
let logoSVG = """
<svg width="512" height="512" viewBox="0 0 512 512" xmlns="http://www.w3.org/2000/svg">
  <rect width="512" height="512" rx="100" fill="#1a1a2e"/>
  
  <path d="M100 350 L100 200 L256 80 L412 200 L412 350 L300 350 L300 250 L212 250 L212 350 Z" 
        fill="none" stroke="#e94560" stroke-width="25" stroke-linecap="round" stroke-linejoin="round"/>
  
  <circle cx="256" cy="180" r="20" fill="#fff"/>
  <circle cx="100" cy="200" r="15" fill="#fff" opacity="0.6"/>
  <circle cx="412" cy="200" r="15" fill="#fff" opacity="0.6"/>
  
  <line x1="256" y1="180" x2="100" y2="200" stroke="#fff" stroke-width="4" opacity="0.4"/>
  <line x1="256" y1="180" x2="412" y2="200" stroke="#fff" stroke-width="4" opacity="0.4"/>
  
  <text x="256" y="450" font-family="Arial, sans-serif" font-weight="bold" font-size="60" 
        fill="#fff" text-anchor="middle" letter-spacing="4">ELEUSIS</text>
</svg>
"""

// 2. DISEÑO DEL FAVICON (VERSIÓN SIMPLIFICADA)
let faviconSVG = """
<svg width="64" height="64" viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg">
  <rect width="64" height="64" rx="12" fill="#e94560"/>
  <path d="M12 44 L12 25 L32 10 L52 25 L52 44 L38 44 L38 32 L26 32 L26 44 Z" 
        fill="white"/>
</svg>
"""

print("\n🎨 [ARTISTA]: Generando activos gráficos...")

// 3. GUARDAR ARCHIVOS
try? fileManager.createDirectory(at: assetsURL, withIntermediateDirectories: true)
try? logoSVG.write(to: assetsURL.appendingPathComponent("logo.svg"), atomically: true, encoding: .utf8)
// Guardamos favicon en la raiz de docs para que el navegador lo encuentre rápido
try? faviconSVG.write(to: repoURL.appendingPathComponent("docs/favicon.svg"), atomically: true, encoding: .utf8)

// 4. ACTUALIZAR HTML PARA INCLUIR LOGO
let htmlPath = repoURL.appendingPathComponent("docs/index.html")
if var html = try? String(contentsOf: htmlPath, encoding: .utf8) {
    // Inyectar Favicon y Logo en el HTML existente
    html = html.replacingOccurrences(of: "<head>", with: """
    <head>
        <link rel="icon" type="image/svg+xml" href="favicon.svg">
    """)
    html = html.replacingOccurrences(of: "<h1>ELEUSIS", with: """
    <img src="assets/logo.svg" alt="Logo Eleusis" style="width: 120px; margin-bottom: 20px;">
            <h1>ELEUSIS
    """)
    try? html.write(to: htmlPath, atomically: true, encoding: .utf8)
    print("   ✅ HTML actualizado con Logo y Favicon.")
}

// 5. SUBIDA RÁPIDA
func run(_ args: String...) {
    let task = Process()
    task.executableURL = URL(fileURLWithPath: "/usr/bin/git")
    task.arguments = args
    task.currentDirectoryURL = repoURL
    try? task.run(); task.waitUntilExit()
}

print("🚀 Actualizando Identidad en la Nube...")
run("add", ".")
run("commit", "-m", "Diseño: Inyección de Logo SVG y Favicon")
run("push", "origin", "main")

print("\n🏁 MARCA APLICADA. Tu web ahora tiene el logo de Eleusis.")

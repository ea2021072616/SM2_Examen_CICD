# VanguardMoney - Examen CI/CD

![CI/CD Pipeline](https://github.com/ea2021072616/SM2_Examen_CICD/actions/workflows/ci-pipeline.yml/badge.svg)

---

## 📋 Datos del Alumno

| Campo | Información |
|-------|-------------|
| **Nombre** | Erick Yoel Ayma Choque |
| **Curso** | Desarrollo de Aplicaciones Móviles |
| **Examen** | Auditoría de Sistemas - Unidad III |
| **Tecnología** | Flutter |
| **Proyecto** | VanguardMoney |

---

## 🔗 Enlace al Repositorio

**GitHub:** [https://github.com/ea2021072616/SM2_Examen_CICD](https://github.com/ea2021072616/SM2_Examen_CICD)

---

## 🎯 Objetivo del Examen

Implementar un flujo de trabajo (Pipeline) de Integración y Entrega Continua en GitHub Actions que:

1. ✅ Verifique la lógica de negocio (Tests Unitarios)
2. ✅ Audite la calidad del código (Linting)
3. ✅ Compile y genere el instalable automáticamente (APK)

---

## 🧪 Funciones Implementadas y Tests

Se creó la clase `Validator` en `lib/core/utils/validator.dart` con las siguientes funciones:

| # | Función | Descripción | Criterio de Prueba |
|---|---------|-------------|-------------------|
| 1 | `isValidEmail` | Validar Email | Retorna `true` si contiene "@" y "." |
| 2 | `isSecurePassword` | Seguridad Contraseña | Retorna `true` si longitud > 6 caracteres |
| 3 | `calculateDiscount` | Calculadora Descuento | Retorna el precio final con descuento aplicado |
| 4 | `isInValidRange` | Rango Válido | Retorna `true` si número está entre 1 y 10 |
| 5 | `toUpperCaseText` | Texto a Mayúsculas | Retorna el texto en mayúsculas |

---

## ⚙️ Configuración del Pipeline CI/CD

El archivo `.github/workflows/ci-pipeline.yml` ejecuta los siguientes pasos:

```yaml
1. Checkout Code        → Descarga el código del repositorio
2. Setup Flutter        → Configura Flutter 3.24.0
3. Setup Java           → Configura Java 17 para Android
4. Install Dependencies → flutter pub get
5. Code Quality Check   → flutter analyze
6. Run Unit Tests       → flutter test
7. Build Application    → flutter build apk --release
8. Upload Artifact      → Sube el APK como artefacto
```

---

## 📸 Evidencias

### Evidencia de Tests Unitarios

> *Captura de pantalla del log de GitHub Actions mostrando que los 5 tests pasaron correctamente*

![Tests Passing](./evidencias/tests_passing.png)

### Evidencia de Construcción (Artifacts)

> *Captura de pantalla de la sección "Artifacts" mostrando el APK listo para descargar*

![Artifacts](./evidencias/artifacts.png)

---

## 📁 Estructura del Proyecto

```
SM2_Examen_CICD/
├── .github/
│   └── workflows/
│       └── ci-pipeline.yml     # Workflow de CI/CD
├── lib/
│   └── core/
│       └── utils/
│           └── validator.dart  # Clase con 5 funciones de validación
├── test/
│   └── validator_test.dart     # Tests unitarios (5 tests)
└── README.md                   # Este archivo
```

---

## 🚀 Comandos Útiles

```bash
# Instalar dependencias
flutter pub get

# Ejecutar análisis de código
flutter analyze

# Ejecutar tests unitarios
flutter test

# Construir APK
flutter build apk --release
```

---

## 📝 Notas Adicionales

- El repositorio es **público** para permitir el uso gratuito de GitHub Actions
- Se utilizó **ubuntu-latest** como runner para evitar costos adicionales
- El APK generado se encuentra disponible en la sección **Artifacts** de cada ejecución del workflow

---

## ✅ Estado del Pipeline

El badge al inicio de este documento muestra el estado actual del pipeline:
- 🟢 **Passing**: Todo funciona correctamente
- 🔴 **Failing**: Hay errores que necesitan corrección

---

*Examen Práctico - Auditoría de Sistemas - Unidad III*
*DevOps Móvil: Automatización de Pruebas y Despliegue (CI/CD)*

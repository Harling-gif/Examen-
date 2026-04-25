import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print("\n===== MENÚ DE AMORTIZACIÓN =====");
    print("1. Lineal (L)");
    print("2. Regresivo 1 (Rs1)");
    print("3. Saldo decreciente 2 (DB2)");
    print("4. DB1/SL");
    print("5. DB2/SL");
    print("6. Convenio de medio año");
    print("7. Guía de usuario");
    print("8. Amortización definida por el usuario");
    print("9. Salir");

    stdout.write("Seleccione una opción: ");
    int opcion = int.parse(stdin.readLineSync()!);

    if (opcion == 9) break;

    switch (opcion) {
      case 1:
        metodoLineal();
        break;
      case 2:
        metodoRegresivo1();
        break;
      case 3:
        metodoDB2();
        break;
      case 4:
        metodoDB1SL();
        break;
      case 5:
        metodoDB2SL();
        break;
      case 6:
        metodoMedioAnio();
        break;
      case 7:
        guiaUsuario();
        break;
      case 8:
        metodoUsuario();
        break;
      default:
        print("Opción inválida");
    }
  }
}

double pedir(String mensaje) {
  stdout.write(mensaje);
  return double.parse(stdin.readLineSync()!);
}

/// 1. LINEAL
void metodoLineal() {
  double costo = pedir("Costo del activo: ");
  double residual = pedir("Valor residual: ");
  double vida = pedir("Vida útil (años): ");

  double depreciacionAnual = (costo - residual) / vida;

  print("\nDepreciación anual: $depreciacionAnual");

  double valor = costo;
  for (int i = 1; i <= vida; i++) {
    valor -= depreciacionAnual;
    print(
      "Año $i -> Depreciación: $depreciacionAnual | Valor libro: ${valor.toStringAsFixed(2)}",
    );
  }
}

/// 2. REGRESIVO 1
void metodoRegresivo1() {
  double valor = pedir("Valor inicial: ");
  double tasa = pedir("Porcentaje (%): ") / 100;
  int anos = pedir("Años: ").toInt();

  for (int i = 1; i <= anos; i++) {
    double dep = valor * tasa;
    valor -= dep;
    print(
      "Año $i -> Dep: ${dep.toStringAsFixed(2)} | Valor: ${valor.toStringAsFixed(2)}",
    );
  }
}

/// 3. DB2
void metodoDB2() {
  double valor = pedir("Valor inicial: ");
  double tasa = pedir("Porcentaje (%): ") / 100;
  int anos = pedir("Años: ").toInt();

  for (int i = 1; i <= anos; i++) {
    double dep = valor * (1 - pow((1 - tasa), 1));
    valor -= dep;
    print(
      "Año $i -> Dep: ${dep.toStringAsFixed(2)} | Valor: ${valor.toStringAsFixed(2)}",
    );
  }
}

/// 4. DB1/SL
void metodoDB1SL() {
  double costo = pedir("Costo: ");
  double tasa = pedir("Tasa (%): ") / 100;
  int vida = pedir("Vida útil: ").toInt();

  double valor = costo;

  for (int i = 1; i <= vida; i++) {
    double depDB = valor * tasa;
    double depSL = valor / (vida - i + 1);

    double dep = max(depDB, depSL);
    valor -= dep;

    print(
      "Año $i -> Dep: ${dep.toStringAsFixed(2)} | Valor: ${valor.toStringAsFixed(2)}",
    );
  }
}

/// 5. DB2/SL
void metodoDB2SL() {
  double costo = pedir("Costo: ");
  double tasa = pedir("Tasa (%): ") / 100;
  int vida = pedir("Vida útil: ").toInt();

  double valor = costo;

  for (int i = 1; i <= vida; i++) {
    double depDB2 = valor * (1 - pow((1 - tasa), 1));
    double depSL = valor / (vida - i + 1);

    double dep = max(depDB2, depSL);
    valor -= dep;

    print(
      "Año $i -> Dep: ${dep.toStringAsFixed(2)} | Valor: ${valor.toStringAsFixed(2)}",
    );
  }
}

/// 6. CONVENIO MEDIO AÑO
void metodoMedioAnio() {
  double costo = pedir("Costo: ");
  double vida = pedir("Vida útil: ");

  double depAnual = costo / vida;

  print("\nPrimer año (medio): ${depAnual / 2}");
  double valor = costo - (depAnual / 2);

  for (int i = 2; i <= vida; i++) {
    valor -= depAnual;
    print("Año $i -> Dep: $depAnual | Valor: ${valor.toStringAsFixed(2)}");
  }

  print("Último medio año: ${depAnual / 2}");
}

/// 7. GUÍA
void guiaUsuario() {
  print("""
Guía rápida:

- Lineal: mismo valor cada año
- Regresivo: más depreciación al inicio
- DB1/DB2: variantes aceleradas
- DB/SL: combina ambos métodos
- Medio año: primer y último año reducido
- Usuario: tú defines los valores

""");
}

/// 8. DEFINIDO POR USUARIO
void metodoUsuario() {
  double valor = pedir("Valor inicial: ");
  int anos = pedir("Número de años: ").toInt();

  for (int i = 1; i <= anos; i++) {
    double dep = pedir("Depreciación año $i: ");
    valor -= dep;
    print("Año $i -> Valor restante: ${valor.toStringAsFixed(2)}");
  }
}

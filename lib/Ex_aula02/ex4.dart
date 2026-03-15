/*ATIVIDADE 4. Utilizando a classe Laptop do exercício anterior, crie 3 named
constructors. Cada um deve criar uma instância de Laptop que configure:
• um laptop para somente navegação na internet;
• um laptop para uso em escritório;
• um laptop para programação.
Você deve decidir quais configurações serão definidas em cada named
constructor. Por fim, crie instâncias de objetos Laptop utilizando cada um dos
named constructor e imprima seus valores no console. */

class Laptop {
  int id;
  String nome;
  int ram;
  double clockCpu;

  Laptop(this.id, this.nome, this.ram, this.clockCpu);

  Laptop.navegacao(this.id, this.nome) : ram = 4, clockCpu = 1.6;

  Laptop.escritorio(this.id, this.nome) : ram = 8, clockCpu = 2.666;

  Laptop.programacao(this.id, this.nome) : ram = 16, clockCpu = 4.55;

  void infocomputador() {
    print("ID: $id | Modelo: $nome | RAM: ${ram}GB | Clock: ${clockCpu}GHz");
  }
}

void main() {
  var pcNet = Laptop.navegacao(101, "Googles Chromebook");
  var pcWork = Laptop.escritorio(102, "Dell ");
  var pcDev = Laptop.programacao(103, "MacBook Pro");

  pcNet.infocomputador();
  pcWork.infocomputador();
  pcDev.infocomputador();
}

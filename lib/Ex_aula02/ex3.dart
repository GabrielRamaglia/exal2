/*ATIVIDADE 3. Escreva um programa em Dart para criar uma classe Laptop
com as propriedades [id, nome, ram, clockCpu] e crie 3 objetos dela,
imprimindo todos os detalhes. */

void main() {
  var pc1 = Laptop(1, "Dell", 4, 2.333, dono: "João");
  var pc2 = Laptop(2, "VAIO", 8, 4.2666, dono: "lUCAS");
  var pc3 = Laptop(3, "VAIO", 16, 5.3333);
  var pc4 = Laptop(4, "LENOVO", 4, 1.666);

  pc1.infocomputador();
  pc2.infocomputador();
  pc3.infocomputador();
  pc4.infocomputador();
}

class Laptop {
  int id;
  String nome;
  int ram;
  double clockCpu;
  String? dono; // fiz de teste para testar {}e requied e ??

  Laptop(
    this.id,
    this.nome,
    this.ram,
    this.clockCpu, {
    this.dono,
  }); // poderia deixar fixo "sem dono aqui em cima na classe sendo String? dono = "Sem dono" ou, aqui com PARAMETRO NOMEADO PODERIA FZER: {this.dono = "Sem dono"});  E EU PODERIA MUDAR LÁ NA INSTANCIAÇÃO DO OBJETO, SE FICAR SEM, FICA PADRÃO, CASO CONTRARIO... PONHO ALGUMA INFORMAÇÃO.

  void infocomputador() {
    print(
      "PC ID: $id\n Nome: $nome\n Ram: $ram\n clock: $clockCpu\n Dono: ${dono ?? 'Não foi entregue'}\n",
    );
  }
}

/*ATIVIDADE 5. Escreva um programa de cadastro de residências em um portal
de vendas em Dart. Para tal, siga as instruções a seguir:
• Crie uma classe House com as propriedades int id, String name e double
price;
• Implemente um construtor que utilize o this para inicializar os atributos.
• Solicite ao usuário que digite os dados (id, name e price) de 3 casas;
• Crie os objetos da classe com os dados informados e adicione-os a uma
lista;
• Após a criação, use cascade notation (..) para alterar o nome de cada
casa, adicionando o sufixo "(Cadastrada)".
• Use um for-in para imprimir todos os detalhes das casas cadastradas.
Dica: Use stdin.readLineSync() e lembre-se de converter os dados com
int.parse() e double.parse() */
import 'dart:io';

class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);
}

void main() {
  List<House> listaDeCasas = [];

  for (var i = 1; i <= 3; i++) {
    print("xxx --- Cadastro da casa $i --- xxx");
    stdout.write("Digite o ID DA CASA: ");
    int id = int.parse(stdin.readLineSync()!);

    stdout.write("Digite o nome da Casa: ");
    String name = stdin.readLineSync()!;

    stdout.write("Digite o Preço da casa: ");
    double price = double.parse(stdin.readLineSync()!);

    listaDeCasas.add(House(id, name, price));
  }

for (var casa in listaDeCasas) {
    casa..name = "${casa.name} (Cadastrada)";
  }


  print("\nCASAS CADASTRADAS ===");
  for (var casa in listaDeCasas) {
    print("ID: ${casa.id} | Nome: ${casa.name} | Preço: R\$ ${casa.price}");
  }


}

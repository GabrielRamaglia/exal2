/*ATIVIDADE 1. Crie um programa em Dart para um sistema de cadastro de equipamentos do
IFSP. Use `var` para declarar o nome do equipamento como "Impressora 3D", `String`
para o local como "Lab de Protótipos", e `dynamic` para o número de patrimônio,
inicialmente como `12345`. Em seguida, altere o valor de `patrimonio` para `"12345-A"`
(simulando uma mudança de formato). Por fim, imprima os valores e use o operador `is`
para mostrar o tipo atual de cada variável. Use comentários no código para explicar por que
Dart permite mudar o tipo de patrimonio, mas não de local.*/

// prof, preferi já iniciar em poo para praticar neste exercicio. 

class Equipamento {
  Object? nome; // Não posso ou não devo criar atributos com VAR
  String? local; // CRIANDO COMO String
  dynamic num_Patrimonio = 12345; // Criei como dynamic e deixaei o numero padrão inicial

  Equipamento(
    this.nome,
    this.local); // eu fiz o construtor sem o num_padrimonio.

  void exibirdados() {
    return print("O nome é: $nome, esta no: $local, com o número: $num_Patrimonio");
  }
}

void main() {
  var impressora = Equipamento("Impressora 3D", "405B");

  impressora.exibirdados();
  print("É String o num de patrimobio? ${impressora.num_Patrimonio is String}");

  //impressora.local = 556; // Provando que não consigo mudar o tipo de variável ou atributo quando esta como String (por isso usar o Dynamic)

  impressora.num_Patrimonio = "12345-A";

  print("É String o num de patrimobio? ${impressora.num_Patrimonio is String}");

  print("É String? ${impressora.local is String}"); // aqui eu provando que criou como uma string

  impressora.exibirdados();
}

/*ATIVIDADE 2. Crie um programa em Dart que simule o cadastro de um funcionário em uma
empresa. Para compor o programa, crie a função cadastrarFuncionario que deve
receber dois parâmetros nomeados: String nome (obrigatório) e String? cargo
(opcional). Imprima uma mensagem de boas-vindas, incluindo o cargo apenas se ele for
informado.

Exemplo de chamada: cadastrarFuncionario(nome: "Ana", cargo:
"Analista") ou cadastrarFuncionario(nome: "Carlos"). */

void main() {
  print("Olá quem é você? ");
  Funcionario f1 = Funcionario(nome: "Carlos Manoel"); //Passei
  Funcionario f2 = Funcionario(nome: "Alexandre Magno", cargo: "Tintureiro A" );

  f1.cadastrarFuncionario(nome: "Carlos Manoel");
  f2.cadastrarFuncionario(nome: "Alexandre"); // interessante notar que nessse teste mesmo eu tendo completado atributo do objeto se não passei como parametro ele não vai chama-lo dentro da função, agora observe abaixo: 
  f2.cadastrarFuncionario(nome: "Alexandre Magno", cargo: "Tintureito A");
}

class Funcionario {
  String nome = "nome";
  String? cargo;

  Funcionario({required this.nome, this.cargo});

  void cadastrarFuncionario({required String nome, String? cargo}) { // Se fosse só uma função não precisa colocar os parametros***, eles viriam do objeto!!! 
    if (cargo == null) {
      print("Olá, eu sou o funcionário $nome! E não vou revelar meu cargo!!!");
    } else {
      print("Meu nome é: $nome! e Eu atuo como $cargo");
    }
  }
}

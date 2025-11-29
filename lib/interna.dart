import 'package:appflutter/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Interna extends StatefulWidget {
  const Interna({super.key});

  @override
  State<Interna> createState() => _InternaState();
}

class _InternaState extends State<Interna> {
  int contador = 0;
  final int minimo = 0;
  final int maximo = 30;

  @override
  Widget build(BuildContext context) {
    // pega o usuário logado
    final user = FirebaseAuth.instance.currentUser;
    final nome = user?.displayName ?? "Usuário";

    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'TELA INTERNA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blueAccent, width: 2),
          ),
          child: Column(
            children: [
              // ----------- Mensagem de boas-vindas ----------
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Bem-vindo, Sr(a) "),
                    Text(
                      nome,
                      style: const TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(color: Colors.blueAccent),

              const SizedBox(height: 20),

              // ----------- CONTADOR -----------
              Text(
                "$contador",
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: (contador >= maximo) ? Colors.red : Colors.black,
                ),
              ),

              if (contador >= maximo)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    "Limite máximo atingido!",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              // ----------- BOTÕES + e - -----------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: (contador > minimo)
                        ? () {
                            setState(() => contador--);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 15),
                      backgroundColor: Colors.blueAccent,
                    ),
                    child: const Text(
                      "-",
                      style: TextStyle(fontSize: 30, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 40),
                  ElevatedButton(
                    onPressed: (contador < maximo)
                        ? () {
                            setState(() => contador++);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 15),
                      backgroundColor: Colors.blueAccent,
                    ),
                    child: const Text(
                      "+",
                      style: TextStyle(fontSize: 30, color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ----------- BOTÃO LOGOUT -----------
              ElevatedButton(
                onPressed: () {
                  AuthService().logout();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.fromLTRB(80, 15, 80, 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Sair",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

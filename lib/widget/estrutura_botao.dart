import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:levelup/domain/universidade.dart';
import 'package:levelup/api/localizacao_api.dart';
import '../provider/favorito_provider.dart';
import '../telas/mapa_universidades.dart';
import 'package:provider/provider.dart';

class EstruturaBotao extends StatefulWidget {
  final Universidade universidade;
  const EstruturaBotao({super.key, required this.universidade});

  @override
  State<EstruturaBotao> createState() => _EstruturaBotaoState();
}

class _EstruturaBotaoState extends State<EstruturaBotao> {
  bool _carregandoMapa = false;
  final LocalizacaoApi _localizacaoApi = LocalizacaoApi();

  Future<void> _abrirMapa() async {
    setState(() => _carregandoMapa = true);
    final localizacao = await _localizacaoApi.findByUniversidade(widget.universidade);

    if (!mounted) return;
    setState(() => _carregandoMapa = false);

    if (localizacao != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MapaUniversidades(localizacao: localizacao, universidade: widget.universidade),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível obter a localização desta universidade.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritoProvider = context.watch<FavoritoProvider>();

    final bool favoritado = favoritoProvider.favoritosUni.any(
          (u) => u.razao_social == widget.universidade.razao_social,
    );

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _carregandoMapa ? null : _abrirMapa,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFBDE0FE),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              elevation: 4,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: IconButton(
                    onPressed: () {
                      if(favoritado){
                        context.read<FavoritoProvider>().removeFavorito(widget.universidade);
                      }else{
                        context.read<FavoritoProvider>().addFavorito(widget.universidade);
                      }
                    },
                    icon: const Icon(Icons.favorite, size: 20),
                    color: favoritado ? Colors.pinkAccent : const Color(0xFF70BDFB),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.universidade.nome_fantasia,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inika(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            widget.universidade.municipio,
                            style: GoogleFonts.inika(fontSize: 12),
                          ),
                          Text(' | ', style: GoogleFonts.inika(fontSize: 12)),
                          Text(
                            widget.universidade.uf,
                            style: GoogleFonts.inika(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (_carregandoMapa)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
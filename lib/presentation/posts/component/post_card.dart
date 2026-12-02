import 'package:material_ui/material_ui.dart';

/// Card autonoma: non legge né il tema né il modello dati dell'app.
/// Margini e dimensioni li decide il chiamante avvolgendola in Padding/SizedBox.
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.title,
    required this.description,
    this.titleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
    this.descriptionStyle = const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.4,
    ),
    this.titleColor = const Color(0xFF1B1B1F),
    this.descriptionColor = const Color(0xFF5E5E66),
    this.textAlign = TextAlign.start,
    this.descriptionMaxLines = 3,
    this.onTap,
  });

  final String title;
  final String description;
  final TextStyle titleStyle;
  final TextStyle descriptionStyle;
  final Color titleColor;
  final Color descriptionColor;
  final TextAlign textAlign;
  final int descriptionMaxLines;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: EdgeInsets.zero,
      color: Colors.white,
      clipBehavior: Clip.antiAlias, // ritaglia l'effetto onda sui bordi tondi
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            // stretch: i Text occupano tutta la larghezza, così textAlign funziona
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                textAlign: textAlign,
                style: titleStyle.copyWith(color: titleColor),
              ),
              const SizedBox(height: 24),
              Text(
                description,
                textAlign: textAlign,
                maxLines: descriptionMaxLines,
                overflow: TextOverflow.ellipsis,
                style: descriptionStyle.copyWith(color: descriptionColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

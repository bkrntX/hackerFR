
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class LoadingShimmer extends StatelessWidget {
  const LoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,

          child: ListTile(
            leading: Container(
              height: 50,
              width: 50,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),

            title: Container(
              height: 15,
              color: Colors.white,
            ),

            subtitle: Container(
              margin: const EdgeInsets.only(top: 8),
              height: 12,
              width: 100,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}

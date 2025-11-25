import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:krushit_avdev_shopping_app/Configurations/custom_global.dart';
import 'package:krushit_avdev_shopping_app/CustomWidgets/productCard.dart';
import '../ProductDetails/MasterProductDetailsScreen.dart';


//KB: Using consumerState for state management
class ViewProductListScreen extends ConsumerStatefulWidget {
  const ViewProductListScreen({super.key});
  @override
  ConsumerState<ViewProductListScreen> createState() =>
      _ViewProductListScreenState();
}

class _ViewProductListScreenState extends ConsumerState<ViewProductListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  // KB: Calling/Notifing yhe state that the page has reached maxscroll - 200 greater pixels. If that is true call the next set of data
  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productListProvider.notifier).loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      productListProvider,
    ); // KB: Getting the state/condition of the data for the List Provider. This helps in checkig the page has loaded the data or not
    return Padding(
      padding: EdgeInsets.only(
        left: MediaQuery.of(context).size.width * 0.03,
        right: MediaQuery.of(context).size.width * 0.03,
      ),
      child: Column(
        children: [
          Expanded(
            child: Builder(
              builder: (_) {
                if (state.isLoading && state.products.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.error != null && state.products.isEmpty) {
                  debugPrint(
                    "ERROR ${state.error}",
                  ); // KB: checking error content
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset("assets/Images/error_image.png"),
                        SizedBox(height: 10),
                        Text(
                          'Please connect to the internet\nTo reload the page.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.red.shade700,
                            fontSize:
                                MediaQuery.of(context).size.height * 0.025,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              elevation: WidgetStatePropertyAll(10),
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.blueAccent,
                              ),
                              shape: WidgetStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    5,
                                  ),
                                  side: BorderSide(color: Colors.grey),
                                ),
                              ),
                            ),
                            onPressed: () => ref
                                .read(productListProvider.notifier)
                                .loadFirstPage(), // KB: If the button is clicked, the state checks the data again. from first page
                            child: Text(
                              'Try Again',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.019,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                //KB: Gridview with no limit scroll
                return RefreshIndicator(
                  onRefresh: () =>
                      ref.read(productListProvider.notifier).refresh(),
                  child: GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.72,
                        ),
                    itemCount: state.products.length + (state.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= state.products.length) {
                        // loading tile at bottom
                        return const Center(child: CircularProgressIndicator());
                      }
                      final p = state.products[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => MasterProductDetailsScreen(
                                productId: p.item_id,
                              ),
                            ),
                          );
                        },
                        child: ItemCard(item: p),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // KB: Freeing of the memory for optimization
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

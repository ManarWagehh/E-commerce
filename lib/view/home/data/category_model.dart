class CategoryModel {
  final String name;
  final String image;

  CategoryModel({required this.name, required this.image});
}

final List<CategoryModel> defaultCategories = [
  CategoryModel(
    name: 'Smartphones',
    image:
        'https://im.bestcheck.de/img/1200000/1228000/1228966_969789bb140ea01cd1dab7f35b76cb4a696cf89dae0b77e614cdc54cd88213d3.jpg?im=BackgroundColor%2Ccolor%3Dffffff&hash=21a0fc1a6a06e95d8d25f9ff924eb553e48e1676c24af28d19d16c87fc68118d',
  ),
  CategoryModel(
    name: 'Laptops',
    image: 'https://cdn.mos.cms.futurecdn.net/hK7x3XQN7DXF3sFHVnZUQM.jpg',
  ),
  CategoryModel(
    name: 'Furniture',
    image:
        'https://tse3.mm.bing.net/th/id/OIP.vxGXl34OawxUXx-tqZZyhAHaHa?cb=ucfimgc2&rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
  CategoryModel(
    name: 'Shoes',
    image:
        'https://thumbs.dreamstime.com/b/men-s-shoes-sneakers-nature-beauty-fashion-58440743.jpg',
  ),
  CategoryModel(
    name: 'Groceries',
    image:
        'https://midwestcommunity.org/wp-content/uploads/2018/02/Groceries-ThinkstockPhotos-836782690.jpg',
  ),
  CategoryModel(
    name: 'Beauty',
    image:
        'https://tse4.mm.bing.net/th/id/OIP.9tkDf11MPCK92GFgC5yfOQHaGp?cb=ucfimgc2&w=1024&h=919&rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
];

class CategoryBrief {
  final int id;
  final String name;

  const CategoryBrief({required this.id, required this.name});

  factory CategoryBrief.fromJson(Map<String, dynamic> json) => CategoryBrief(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String,
      );
}

class SellerBrief {
  final int id;
  final String nickname;
  final String? profileImage;

  const SellerBrief({
    required this.id,
    required this.nickname,
    this.profileImage,
  });

  factory SellerBrief.fromJson(Map<String, dynamic> json) => SellerBrief(
        id: (json['id'] as num).toInt(),
        nickname: json['nickname'] as String,
        profileImage: json['profileImage'] as String?,
      );
}

class ItemSummary {
  final int id;
  final String title;
  final List<String> images;
  final int startPrice;
  final int? instantPrice;
  final bool hasInstantPrice;
  final String status;
  final int? queueOrder;
  final SellerBrief seller;

  const ItemSummary({
    required this.id,
    required this.title,
    required this.images,
    required this.startPrice,
    this.instantPrice,
    required this.hasInstantPrice,
    required this.status,
    this.queueOrder,
    required this.seller,
  });

  factory ItemSummary.fromJson(Map<String, dynamic> json) => ItemSummary(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        images: ((json['images'] as List?) ?? const []).cast<String>(),
        startPrice: (json['startPrice'] as num).toInt(),
        instantPrice: (json['instantPrice'] as num?)?.toInt(),
        hasInstantPrice: (json['hasInstantPrice'] as bool?) ?? false,
        status: json['status'] as String,
        queueOrder: (json['queueOrder'] as num?)?.toInt(),
        seller: SellerBrief.fromJson(json['seller'] as Map<String, dynamic>),
      );
}

class ItemListPage {
  final List<ItemSummary> items;
  final int total;

  const ItemListPage({required this.items, required this.total});

  factory ItemListPage.fromJson(Map<String, dynamic> json) => ItemListPage(
        items: ((json['items'] as List?) ?? const [])
            .map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: ((json['total'] as num?) ?? 0).toInt(),
      );
}

class ItemDetail {
  final int id;
  final String title;
  final String description;
  final List<String> images;
  final CategoryBrief category;
  final int startPrice;
  final int? instantPrice;
  final String status;
  final DateTime? auctionDate;
  final SellerBrief seller;
  final int? auctionId;

  const ItemDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.category,
    required this.startPrice,
    this.instantPrice,
    required this.status,
    this.auctionDate,
    required this.seller,
    this.auctionId,
  });

  factory ItemDetail.fromJson(Map<String, dynamic> json) => ItemDetail(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        images: ((json['images'] as List?) ?? const []).cast<String>(),
        category:
            CategoryBrief.fromJson(json['category'] as Map<String, dynamic>),
        startPrice: (json['startPrice'] as num).toInt(),
        instantPrice: (json['instantPrice'] as num?)?.toInt(),
        status: json['status'] as String,
        auctionDate: json['auctionDate'] != null
            ? DateTime.tryParse(json['auctionDate'] as String)
            : null,
        seller: SellerBrief.fromJson(json['seller'] as Map<String, dynamic>),
        auctionId: (json['auctionId'] as num?)?.toInt(),
      );

  bool get isLiveAuction =>
      status == 'auctioning' && auctionId != null;
}

class ItemCreated {
  final int id;
  final String status;
  final DateTime? auctionDate;

  const ItemCreated({
    required this.id,
    required this.status,
    this.auctionDate,
  });

  factory ItemCreated.fromJson(Map<String, dynamic> json) => ItemCreated(
        id: (json['id'] as num).toInt(),
        status: json['status'] as String,
        auctionDate: json['auctionDate'] != null
            ? DateTime.tryParse(json['auctionDate'] as String)
            : null,
      );
}

const Map<int, String> kCategoryIdToName = {
  1: '전자기기',
  2: '의류·잡화',
  3: '뷰티·헬스',
  4: '취미·게임',
  5: '도서',
  99: '기타',
};

const Map<String, int> kCategoryNameToId = {
  '전자기기': 1,
  '의류·잡화': 2,
  '뷰티·헬스': 3,
  '취미·게임': 4,
  '도서': 5,
  '기타': 99,
};

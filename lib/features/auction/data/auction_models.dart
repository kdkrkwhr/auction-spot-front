class ItemBriefAuction {
  final int id;
  final String title;
  final int startPrice;

  const ItemBriefAuction({
    required this.id,
    required this.title,
    required this.startPrice,
  });

  factory ItemBriefAuction.fromJson(Map<String, dynamic> json) =>
      ItemBriefAuction(
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        startPrice: (json['startPrice'] as num).toInt(),
      );
}

class ItemDetailAuction {
  final int id;
  final String title;
  final String description;
  final List<String> images;
  final int categoryId;
  final String categoryName;
  final int startPrice;
  final int? instantPrice;

  const ItemDetailAuction({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.categoryId,
    required this.categoryName,
    required this.startPrice,
    this.instantPrice,
  });

  factory ItemDetailAuction.fromJson(Map<String, dynamic> json) {
    final cat = (json['category'] as Map?) ?? const {};
    return ItemDetailAuction(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      images: ((json['images'] as List?) ?? const []).cast<String>(),
      categoryId: ((cat['id'] as num?) ?? 0).toInt(),
      categoryName: cat['name'] as String? ?? '',
      startPrice: (json['startPrice'] as num).toInt(),
      instantPrice: (json['instantPrice'] as num?)?.toInt(),
    );
  }
}

class AuctionTodayRow {
  final int id;
  final int queueOrder;
  final String status;
  final ItemBriefAuction item;
  final int? currentPrice;
  final int bidCount;
  final DateTime? startedAt;
  final DateTime? endedAt;

  const AuctionTodayRow({
    required this.id,
    required this.queueOrder,
    required this.status,
    required this.item,
    this.currentPrice,
    required this.bidCount,
    this.startedAt,
    this.endedAt,
  });

  factory AuctionTodayRow.fromJson(Map<String, dynamic> json) =>
      AuctionTodayRow(
        id: (json['id'] as num).toInt(),
        queueOrder: ((json['queueOrder'] as num?) ?? 0).toInt(),
        status: json['status'] as String,
        item: ItemBriefAuction.fromJson(json['item'] as Map<String, dynamic>),
        currentPrice: (json['currentPrice'] as num?)?.toInt(),
        bidCount: ((json['bidCount'] as num?) ?? 0).toInt(),
        startedAt: json['startedAt'] != null
            ? DateTime.tryParse(json['startedAt'] as String)
            : null,
        endedAt: json['endedAt'] != null
            ? DateTime.tryParse(json['endedAt'] as String)
            : null,
      );
}

class AuctionDetail {
  final int id;
  final String status;
  final ItemDetailAuction item;
  final int? currentPrice;
  final int bidCount;
  final int timeRemaining;
  final bool isExtended;
  final DateTime? startedAt;

  const AuctionDetail({
    required this.id,
    required this.status,
    required this.item,
    this.currentPrice,
    required this.bidCount,
    required this.timeRemaining,
    required this.isExtended,
    this.startedAt,
  });

  factory AuctionDetail.fromJson(Map<String, dynamic> json) => AuctionDetail(
        id: (json['id'] as num).toInt(),
        status: json['status'] as String,
        item: ItemDetailAuction.fromJson(json['item'] as Map<String, dynamic>),
        currentPrice: (json['currentPrice'] as num?)?.toInt(),
        bidCount: ((json['bidCount'] as num?) ?? 0).toInt(),
        timeRemaining: ((json['timeRemaining'] as num?) ?? 0).toInt(),
        isExtended: (json['isExtended'] as bool?) ?? false,
        startedAt: json['startedAt'] != null
            ? DateTime.tryParse(json['startedAt'] as String)
            : null,
      );
}

class BidRow {
  final int id;
  final int price;
  final String bidderNickname;
  final DateTime createdAt;

  const BidRow({
    required this.id,
    required this.price,
    required this.bidderNickname,
    required this.createdAt,
  });

  factory BidRow.fromJson(Map<String, dynamic> json) {
    final bidder = (json['bidder'] as Map?) ?? const {};
    return BidRow(
      id: (json['id'] as num).toInt(),
      price: (json['price'] as num).toInt(),
      bidderNickname: bidder['nickname'] as String? ?? '익명',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class BidPlaceResult {
  final int bidId;
  final int price;
  final bool isWinning;
  final bool isInstantWin;

  const BidPlaceResult({
    required this.bidId,
    required this.price,
    required this.isWinning,
    required this.isInstantWin,
  });

  factory BidPlaceResult.fromJson(Map<String, dynamic> json) => BidPlaceResult(
        bidId: (json['bidId'] as num).toInt(),
        price: (json['price'] as num).toInt(),
        isWinning: (json['isWinning'] as bool?) ?? false,
        isInstantWin: (json['isInstantWin'] as bool?) ?? false,
      );
}

class AuctionResult {
  final int auctionId;
  final String status;
  final int? finalPrice;
  final int? winnerId;
  final String? winnerNickname;
  final bool isInstantWin;
  final int? chatRoomId;
  final DateTime? chatOpenAt;

  const AuctionResult({
    required this.auctionId,
    required this.status,
    this.finalPrice,
    this.winnerId,
    this.winnerNickname,
    required this.isInstantWin,
    this.chatRoomId,
    this.chatOpenAt,
  });

  factory AuctionResult.fromJson(Map<String, dynamic> json) {
    final winner = json['winner'] as Map?;
    return AuctionResult(
      auctionId: (json['auctionId'] as num).toInt(),
      status: json['status'] as String,
      finalPrice: (json['finalPrice'] as num?)?.toInt(),
      winnerId: (winner?['id'] as num?)?.toInt(),
      winnerNickname: winner?['nickname'] as String?,
      isInstantWin: (json['isInstantWin'] as bool?) ?? false,
      chatRoomId: (json['chatRoomId'] as num?)?.toInt(),
      chatOpenAt: json['chatOpenAt'] != null
          ? DateTime.tryParse(json['chatOpenAt'] as String)
          : null,
    );
  }
}

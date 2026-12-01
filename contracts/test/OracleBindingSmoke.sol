// SPDX-License-Identifier: AGPL-3.0
pragma solidity 0.8.24;

import {ConstantsBS} from "../ConstantsBS.sol";
import {IFeedProviderBS} from "../IFeedProviderBS.sol";
import {IOracleBS} from "../IOracleBS.sol";

contract FixtureFeed is IFeedProviderBS {
    function getLatestFeedData(
        Feed memory feed
    ) external pure returns (FeedData memory) {
        require(feed.id == ConstantsBS.FEED_ID_OPTION_MARK_PRICE);
        require(feed.parameters.enumerable.length == 4);
        require(feed.parameters.enumerable[0] == ConstantsBS.OPTION_TYPE_CALL);
        require(feed.parameters.enumerable[1] == ConstantsBS.IV_LEVEL_TYPE_STRIKE);
        require(feed.parameters.enumerable[2] == ConstantsBS.EXPIRY_TYPE_TIMESTAMP);
        require(feed.parameters.enumerable[3] == ConstantsBS.BASE_ASSET_BTC);
        IOracleBS.OptionParameters memory decoded = abi.decode(
            feed.parameters.other,
            (IOracleBS.OptionParameters)
        );
        require(decoded.expiry == 1_800_000_000);
        require(decoded.ivLevelValue == 75_000);
        return FeedData({value: -125, timestamp: 1_700_000_000});
    }
}

contract OracleBindingSmoke {
    constructor() {
        IFeedProviderBS provider = new FixtureFeed();
        uint8[] memory indexes = new uint8[](4);
        indexes[0] = ConstantsBS.OPTION_TYPE_CALL;
        indexes[1] = ConstantsBS.IV_LEVEL_TYPE_STRIKE;
        indexes[2] = ConstantsBS.EXPIRY_TYPE_TIMESTAMP;
        indexes[3] = ConstantsBS.BASE_ASSET_BTC;
        IFeedProviderBS.Feed memory feed = IFeedProviderBS.Feed({
            id: ConstantsBS.FEED_ID_OPTION_MARK_PRICE,
            parameters: IFeedProviderBS.FeedParameters({
                enumerable: indexes,
                other: abi.encode(IOracleBS.OptionParameters({
                    expiry: 1_800_000_000,
                    ivLevelValue: 75_000
                }))
            })
        });
        IFeedProviderBS.FeedData memory data = provider.getLatestFeedData(feed);
        require(data.value == -125 && data.timestamp == 1_700_000_000);
    }
}

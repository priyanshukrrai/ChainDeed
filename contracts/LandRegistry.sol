// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title LandRegistry
 * @notice An on-chain land registry for the Ethereum Sepolia testnet.
 *         Anyone can register a property, list it for sale, and another wallet
 *         can pay in (test) ETH to buy it — ownership transfers on-chain and
 *         every action emits an event with a real transaction hash.
 */
contract LandRegistry {
    struct Land {
        uint256 id;
        string plotId;       // e.g. "SUR-88/2"
        string ownerName;    // human-readable owner name
        string location;     // village / city / district
        uint256 area;        // area in square feet
        uint256 valuation;   // declared valuation (e.g. in INR)
        address holder;      // current on-chain owner (wallet)
        uint256 priceWei;    // sale price in wei (0 = not for sale)
        uint256 registeredAt;// block timestamp
        bool exists;
    }

    uint256 public propertyCount;
    mapping(uint256 => Land) public lands;
    uint256[] private _ids;

    event PropertyRegistered(
        uint256 indexed id,
        string plotId,
        address indexed holder,
        string ownerName,
        uint256 valuation
    );
    event ListedForSale(uint256 indexed id, uint256 priceWei);
    event OwnershipTransferred(
        uint256 indexed id,
        address indexed from,
        address indexed to,
        string newOwnerName,
        uint256 pricePaid
    );

    /// @notice Register a new property. The caller becomes the on-chain holder.
    function registerProperty(
        string calldata plotId,
        string calldata ownerName,
        string calldata location,
        uint256 area,
        uint256 valuation
    ) external returns (uint256) {
        propertyCount += 1;
        uint256 id = propertyCount;
        lands[id] = Land({
            id: id,
            plotId: plotId,
            ownerName: ownerName,
            location: location,
            area: area,
            valuation: valuation,
            holder: msg.sender,
            priceWei: 0,
            registeredAt: block.timestamp,
            exists: true
        });
        _ids.push(id);
        emit PropertyRegistered(id, plotId, msg.sender, ownerName, valuation);
        return id;
    }

    /// @notice List a property you own for sale at a price in wei.
    function listForSale(uint256 id, uint256 priceWei) external {
        require(lands[id].exists, "No such property");
        require(lands[id].holder == msg.sender, "Only holder can list");
        lands[id].priceWei = priceWei;
        emit ListedForSale(id, priceWei);
    }

    /// @notice Buy a listed property by paying its price in ETH.
    ///         The ETH is forwarded to the seller and ownership transfers.
    function buyProperty(uint256 id, string calldata newOwnerName)
        external
        payable
    {
        Land storage land = lands[id];
        require(land.exists, "No such property");
        require(land.priceWei > 0, "Not for sale");
        require(msg.value >= land.priceWei, "Insufficient payment");
        require(land.holder != msg.sender, "You already own this");

        address from = land.holder;
        uint256 paid = msg.value;

        // Effects
        land.holder = msg.sender;
        land.ownerName = newOwnerName;
        land.priceWei = 0;

        // Interaction: forward funds to the seller
        (bool sent, ) = payable(from).call{value: paid}("");
        require(sent, "Payment to seller failed");

        emit OwnershipTransferred(id, from, msg.sender, newOwnerName, paid);
    }

    /// @notice Gift / transfer ownership without payment (only current holder).
    function transferOwnership(
        uint256 id,
        address to,
        string calldata newOwnerName
    ) external {
        require(lands[id].exists, "No such property");
        require(lands[id].holder == msg.sender, "Only holder can transfer");
        require(to != address(0), "Invalid address");
        address from = lands[id].holder;
        lands[id].holder = to;
        lands[id].ownerName = newOwnerName;
        lands[id].priceWei = 0;
        emit OwnershipTransferred(id, from, to, newOwnerName, 0);
    }

    /// @notice Return every registered property (for the registry view).
    function getAllProperties() external view returns (Land[] memory) {
        Land[] memory out = new Land[](_ids.length);
        for (uint256 i = 0; i < _ids.length; i++) {
            out[i] = lands[_ids[i]];
        }
        return out;
    }

    /// @notice Return a single property by id.
    function getProperty(uint256 id) external view returns (Land memory) {
        require(lands[id].exists, "No such property");
        return lands[id];
    }
}

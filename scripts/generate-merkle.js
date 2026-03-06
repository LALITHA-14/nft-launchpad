import { MerkleTree } from "merkletreejs"
import keccak256 from "keccak256"
import fs from "fs"

const allowlist = JSON.parse(fs.readFileSync("allowlist.json"))

const leaves = allowlist.map(x => keccak256(x))
const tree = new MerkleTree(leaves, keccak256, { sortPairs: true })

const root = tree.getHexRoot()

console.log("Merkle Root:", root)
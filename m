Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892855;
	b=oBQYFHIPYlORq9RZszE1MIgI6F/763I5ee9+6uWKJbGDUK5w9GZo6XdYB+igMIuaIVpM
	 qOQLEwgf47EuO51j3CgFkVagMpHzeDnan+uXVwXGTFynNNSzaBWnoCbDEBvI0MjpbaioV
	 iDqmg5twxJyGuzcIkoFLJrN6OkKnh5vemj+RMd3lKUQdnv+73f/zOV3AUDu9Z8+alGzIB
	 HLlUnu6k5g38Y0XRP41rjx4Mkob+JcAvx/wNz+pa7xiheS1dnWA53Qt776wlm5UJI2SOA
	 xFY7oykHPGq0EGWLJWxACNr04tiChViCbIvzBjbl0TVMUoON9cEVEHufBdUc+CHy+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uYISMfW6my3nuoB9RIU6YdswMqGBVqQ5/fzICkY9vC8=;
	b=mtQi9r7fOcEWtQhc61/zk8opanj4XTN1SI0Azp2q2Ml0V6Z/6YAE8dKTTDHolYfVSpCE
	 hjEnfRShY5RDEDpUQT46Kb97UQ2juI6cEJWur4zFGa0jsTqZXpTju/XBki9s9MwK49CNo
	 AS8n3KkXroh4zjuc4rsULdE8qHQJRf+X6DnOG+VWyk2Hw0yIyBwIBOlrRaRWImmO+7AM4
	 Gzl0/Gt5rf4B6Geg/9AQZFbgm8fpPMNtjnLq9xX3oYqJOvqu/62HEj8ZwFbOoCoj3+RKV
	 tK0n7RBsdR4jUeXsOj5iSAh1fjiz5f+NHPP07HWut7KHHJVAPCKnwvG52oTTsA9LNCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNbkMvRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A320D606A698;
	Thu, 10 Dec 2026 08:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNbkMvRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D081F00A20;
	Thu, 10 Dec 2026 08:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892855;
	bh=uYISMfW6my3nuoB9RIU6YdswMqGBVqQ5/fzICkY9vC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dNbkMvRCtDi+hdFxwVPvjGzrC+efe2DT01i19UOMUnHA7aV/0hSrNCVh1F1X/FNCd
	 NdgAJ8NjyKZ1Q7U4d8yg7QkVn6/V8UgpfNYmFSMVBN+2v8WOlok5kUTMLJ4/qkTqAU
	 NaawyHABXQmuXupkCmYu6ykfJziG4LN8Ej/NJJ/5TN3hEF6Z6V3BXTB9WLuSREA0xj
	 K9FXBvNuyqmaV9VRr+SzB+SV94Zw8vAWhONZUygLQdvJptHGC8K37JlRQRcCBAhFPk
	 F32l31DZbdGGrpeMkzcS5r7UBQwnHGsULgnyYJEUYRYc4SupUE8CkEs9HUijHpFVjx
	 RAFILwHg51XiA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: add array-to-rdev sector mapping callback
Date: Thu, 10 Dec 2026 16:53:38 +0800
Message-ID: <20261210085356.413116-8-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yu Kuai <yukuai@fygo.io>

A common MD request path needs to ask each personality how an array
sector maps to a specific member device without moving request handling
into the personality.

Add ->map_sector() to translate one array offset to an rdev offset. No
personality implements the callback yet.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index 403496ab34b6..f006f51f0274 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -748,10 +748,17 @@ extern void mddev_unlock(struct mddev *mddev);
 struct md_personality
 {
 	struct md_submodule_head head;
 
 	bool __must_check (*make_request)(struct mddev *mddev, struct bio *bio);
+	/*
+	 * Map an array-relative @offset to the corresponding rdev-relative
+	 * sector on @rdev, including @rdev->data_offset. Return MaxSector if
+	 * @offset is not mapped to @rdev.
+	 */
+	sector_t (*map_sector)(struct mddev *mddev, struct md_rdev *rdev,
+			       sector_t offset);
 	/*
 	 * start up works that do NOT require md_thread. tasks that
 	 * requires md_thread should go into start()
 	 */
 	int (*run)(struct mddev *mddev);
-- 
2.51.0

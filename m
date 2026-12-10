Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892888;
	b=KuGNFsQ0NXnJrC20hyfK2z8sGfPQNuXtVQ5EcjJ8kNgyxiWv6CpTg2rGJUK9zJJdbvQw
	 ZQ5BD4F7IsOdBEsEH3+dtQcgHzouTd54eFpK8GrP1kipqK3em8qstCftl323lmTfwEuSC
	 zU3ub8V/gxlOTezonEPgRuervWS9y1Rp46tcJyHdFM+igozgqtPbUsPtQ9waQHN/fCeq6
	 dpO3ud/Rn+vFiMZnvd9+WhTejl2PjY7ZnB8dNnhU5x87U7SdcbGB4w4iHkYj1LcXfUB2u
	 WiMHJhUX/N/gW8vCPNjVfKENJH8oqo3GcvrsyH7n66Hweb7F4poUI9Z9iHLRGJDvx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZmjbS1+ZZ/g3lTT95VdnL9aUauFZFfValDEa8fzfPo=;
	b=Lpo+SgOEGu8JVkdLLeOe+0eKgBFJzUd6JQ/2hdt6aib6/QJKZH+OuqY1Igq8KZh0PD/+
	 cvH50EyscI1rWJvRwx/PCBd3A2dzaoa45zX6Or2ewNEluKmg+m19s/FKf3sNDjE5h20ee
	 sykn+Ip6190dckUtG4vEPi2JQOKy3cKTIGsWfKxI44MYB8DFoAeIQIDTextLTWlZ+FkLc
	 CejwxxSG6diWs5u51tYsCVqXV+kTKHzFxBuUc4KbHcVDT6hQsX/Cg60GaLFI3RyJJORKz
	 HiDhBeRF/MnEjnfhPiDytcNibuqzAUYey429ixRDHW/ESv2YSEzcujSadBm3DPhiVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf+1MHh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2490C60A383E;
	Thu, 10 Dec 2026 08:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf+1MHh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2802D1F00A15;
	Thu, 10 Dec 2026 08:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892887;
	bh=sZmjbS1+ZZ/g3lTT95VdnL9aUauFZFfValDEa8fzfPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf+1MHh8lP7M9ysit7LeD78KrPB3tvz5/fzPqhqfBcilZj0DuEJPnsjJWcpoNQZqR
	 pD7wy8yAEh2/OT9WW3c3tfftgBg4RIKvUowCfScr4WtKRuWO7WB2H/9G+2CE/NSbdX
	 Kr6iE7AE1urzpPna+NHpKUJSW9JBqAvBKhpr6QRrhZ0KqmkfS2Ur44Cx/4Uvr1o2Kj
	 KQdHgqd4BYoa2y94cwjElDOKkKbMQSihekAX/7bgbrj53QHpOkfL/ljxWbvGpNTZTy
	 JCmKsEx2CqaONKEi5hvSustpPVmUgwxh0UjNDnMkYpZkqUrbPBSLkvLNEIO35peyVD
	 kfITSusmZqAUw==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid5: use core discard handling for RAID5 and RAID6
Date: Thu, 10 Dec 2026 16:53:53 +0800
Message-ID: <20261210085356.413116-23-yukuai@kernel.org>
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

RAID5 and RAID6 currently process discard requests through the stripe
engine even when a request covers complete data stripes and can be
translated directly for every member.

Add a ->map_sector() callback that maps full-stripe array boundaries to
the corresponding member chunk. This lets the MD core submit the mapped
discard directly to each active member.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/raid5.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 3a2222d66089..18894ca32494 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8453,10 +8453,13 @@ static int raid5_run(struct mddev *mddev)
 
 	ret = log_init(conf, journal_dev, raid5_has_ppl(conf));
 	if (ret)
 		goto abort;
 
+	assign_bit(MD_FAST_DISCARD, &mddev->flags,
+		   !conf->log && !raid5_has_ppl(conf));
+
 	return 0;
 abort:
 	md_unregister_thread(mddev, &mddev->thread);
 	print_raid5_conf(conf);
 	free_conf(conf);
@@ -9412,20 +9415,36 @@ static sector_t raid5_bitmap_array_sectors(struct mddev *mddev, bool previous)
 		return raid5_size(mddev, mddev->dev_sectors,
 				  conf->previous_raid_disks);
 	return raid5_size(mddev, mddev->dev_sectors, conf->raid_disks);
 }
 
+static sector_t raid5_map_sector(struct mddev *mddev, struct md_rdev *rdev,
+				 sector_t offset)
+{
+	struct r5conf *conf = mddev->private;
+	sector_t stripe_sectors = conf->chunk_sectors *
+				 (conf->raid_disks - conf->max_degraded);
+	sector_t stripe = offset;
+
+	if (sector_div(stripe, stripe_sectors))
+		return MaxSector;
+
+	/* A complete data stripe occupies one chunk on every member. */
+	return stripe * conf->chunk_sectors + rdev->data_offset;
+}
+
 static struct md_personality raid6_personality =
 {
 	.head = {
 		.type	= MD_PERSONALITY,
 		.id	= ID_RAID6,
 		.name	= "raid6",
 		.owner	= THIS_MODULE,
 	},
 
 	.make_request	= raid5_make_request,
+	.map_sector	= raid5_map_sector,
 	.run		= raid5_run,
 	.start		= raid5_start,
 	.free		= raid5_free,
 	.status		= raid5_status,
 	.error_handler	= raid5_error,
@@ -9455,10 +9474,11 @@ static struct md_personality raid5_personality =
 		.name	= "raid5",
 		.owner	= THIS_MODULE,
 	},
 
 	.make_request	= raid5_make_request,
+	.map_sector	= raid5_map_sector,
 	.run		= raid5_run,
 	.start		= raid5_start,
 	.free		= raid5_free,
 	.status		= raid5_status,
 	.error_handler	= raid5_error,
-- 
2.51.0

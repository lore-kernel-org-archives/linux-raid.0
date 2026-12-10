Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892883;
	b=mQA8ydSSPBxthq1xJDJgp5KXuBy7q2DuyuUttmOGcM2WHGfmgaZMxtaFDnYvn4nP0oKN
	 QC301MJ2+cKsSEcR+3l3Lq/hu70hKjzcKsgU0HanZaIU1/rMz9ni51TraMs0IKX2HE84j
	 yxdgzn/nl9lzhaLMBVGqk70vvTfj6ZRmlW+ipv6Y7Z6fskPCqASxt1xwBypg1LGizr0w9
	 PSX5IOymWpuyX9vrPwriCKUtUqfhm30psbF6+vHyeyYd/aFRMkiu/V6VdXjB4pPUAG9nC
	 rRTNAF/BTD91gjjrTy5lySHYqen27nL2YYLJq4rPSOripRfM/JeUvWicH4RGbGfAxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=upjnYiGSg0D7swwRqpahM/m/b30IBWHRk6QzJQIP9+Q=;
	b=MV/pkPPOsODMcjSpofA/HpoJTCySNtYow4RQ4jAbY+10zfUa7W+y6NBsR3b7iLoS6lks
	 xNOBtDoJcrfHJPuz+Wn+x38JTOsGDR0dmVTNwusRmzOrjbdApKmXySW2yqBdl1BJfaRYt
	 eZgKSinI3f6fm34B+afrrqgbskh/ao03/NM516TRkNLfL5vRLHgmmTp+cPKK0yjp12yUS
	 /Teij+gMhLqsREOwMNR/jVupg12xMhcxBRDJ58ybTpmXKW5DP7FKCYilHtlHmLWgxCTQV
	 SjPBEFZT4JNJfYOite0HIfSbnGecxD4D+zqz++IDYkQVWXc6ry4i9J6d2E4Aa07isnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/27wZNc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51A5606A69C;
	Thu, 10 Dec 2026 08:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/27wZNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6E91F00A1B;
	Thu, 10 Dec 2026 08:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892883;
	bh=upjnYiGSg0D7swwRqpahM/m/b30IBWHRk6QzJQIP9+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m/27wZNcZu+FBorbkLVMzP2Y6oNtumVS3wtuEHwoXltAHQrag4gFgc5tCYKK1qrHo
	 vIZOR9SxetM9utbOThtr7lE8Bi0MxIFbnKwN3YBY9VDCs5JeOWetO1Ct6o3i7eqbCw
	 +NbGEHYLkOW6TjzNsMiA2zbIVohZSDzAyLCSdjdGR3jfUvaU57qCuLJQ2u7efrNR8J
	 8OwWGG/FW5R4bLzFyl31bT2Ut41JJD39rs8HbAh0GMfq+U9w3EXz9UbQxlCfr63mb3
	 dneMXEbfHVIo83WeqmN/RYP3HqosrGF01scBUEy7oZwtN+R7wzVafS13s+JenXDe+y
	 SN73uCTgn60OQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid1: use core discard handling
Date: Thu, 10 Dec 2026 16:53:51 +0800
Message-ID: <20261210085356.413116-21-yukuai@kernel.org>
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

RAID1 currently sends discard requests through raid1_write_request(),
which allocates an r1bio and member bios even though every mirror uses
the same linear sector mapping.

Implement ->map_sector() as a simple linear mapping so the MD core can
submit discard directly to each active RAID1 member.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/raid1.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 7f3449238e18..2d33a4d55b01 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3232,10 +3232,12 @@ static int raid1_run(struct mddev *mddev)
 	 */
 	rcu_assign_pointer(mddev->thread, conf->thread);
 	rcu_assign_pointer(conf->thread, NULL);
 	mddev->private = conf;
 	set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
+	assign_bit(MD_FAST_DISCARD, &mddev->flags,
+		   !mddev_is_clustered(mddev));
 
 	md_set_array_sectors(mddev, raid1_size(mddev, 0, 0));
 
 	ret = md_integrity_register(mddev);
 	if (ret)
@@ -3414,20 +3416,27 @@ static void *raid1_takeover(struct mddev *mddev)
 		return conf;
 	}
 	return ERR_PTR(-EINVAL);
 }
 
+static sector_t raid1_map_sector(struct mddev *mddev, struct md_rdev *rdev,
+				 sector_t offset)
+{
+	return offset + rdev->data_offset;
+}
+
 static struct md_personality raid1_personality =
 {
 	.head = {
 		.type	= MD_PERSONALITY,
 		.id	= ID_RAID1,
 		.name	= "raid1",
 		.owner	= THIS_MODULE,
 	},
 
 	.make_request	= raid1_make_request,
+	.map_sector	= raid1_map_sector,
 	.run		= raid1_run,
 	.free		= raid1_free,
 	.status		= raid1_status,
 	.error_handler	= raid1_error,
 	.hot_add_disk	= raid1_add_disk,
-- 
2.51.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256702;
	b=LwuKcxh67dszvdpQ6zWQd8rgjEYaHhPUPCTfqU94xVaYq/2sELmTW6DTqJHjPBoLUM8F
	 IReUO/qpUmcWxJ2fmByXObbrMwBTb1w42UFLoSh8pmi9Catk64zA/But1Qg2FcmrXhjKT
	 C/1sjSODTyABTlOe36Y+0NoDTNOk8mR/7ARShDxx6IIma0yfRxsVUuQvOdkUzJxDX1U5n
	 DeYZCy6KDdcOqPcVeYfdPqdYXJaY4oF5lt+iCatysYShVhx9fvMIK1v2sUogN8LbhaIPB
	 rqw+bBlUgAjskk7flwmcKKXkKgFQmGAyuExmjo3Yq0xShncK3+CoHBzcImVU6m1RCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256702;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fjNFzdS+A8RfD5w/IGUfKDQSKFGGItLG96gLT+T5tp4=;
	b=eholUwHhGiniDFm1VYifgiZZ/nj2kbUh+FzxDNG1MXk7YEUG62i117mu4Z2OGtMAGuui
	 r5ZvTNzCcbPfngsDC9gAhrrJwl1+cWcspcTBy9BU7fnY34vgvHEbxKTxxL83hUcaACcd6
	 AngJJN4TXb0OU4JRip2AZsdz83ZkUUX5fL7uT34887yRR7F/whn2sIjC6oB19veOeigr1
	 R/qquRR6loXa+Q9fIqlJcgmoklRPEuMakprqX9yPuNLuEV7kxp23y63rEdNyc3fuCKdXY
	 TxJ77saj3+34oZUadN2MpBRv9u05Gu8+/3mKbliv2dkhUdPaCY2gVxco8K94yORPibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=M4OCBkru;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8901606A31A;
	Sat, 26 Dec 2026 03:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8901606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=M4OCBkru
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2A341C9336; Sat, 26 Dec 2026 12:44:59 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798256699;
	bh=S4YtxsmvQVwzm4JNqosOcgkKkTWh51OEfJAbNfKVOVU=;
	h=From:To:Cc:Subject:Date:From;
	b=M4OCBkru1BbwGlAxsM1yj3NWsbIcXIRlHBYRswSfUa5WAqCBmNRzJezydRDRU7TxX
	 p8DXDX1o/+Rg4R6/dhOV773j0PCnA+zfgjK9RfktB/ECyFjUProczdBUs3sTUrKd+9
	 FGxRsN+DGa3NFBXOscf2c7UCDPIpMlnFIzF3Hm0IltsfpoitukzlIN8oYd+/J3mrEc
	 qmXFn1CxFBAY4pk0m6QkLamMYGuh2BXXrhj46as9U1pGL3PuEHgE1AnER8wZ+95Qmc
	 ZQ24y4GNdsIlWhQVyEwxu3xgKI13xTdhOXamBzSh9Il1LRQxLh9QsEqHJHe1GSgVoN
	 2S1W4Ot9CLS+Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md/raid5: set STRIPE_EXPANDING after the zeroed blocks are
 marked
Message-ID: <20261226-md-raid5-expanding-1@snowrabbit.org>
Date: Sat, 26 Dec 2026 12:42:51 +0900
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

The mdadm test 07reshape5intr, which grows a RAID5 and interrupts the
reshape a few times, sometimes never ends.  The reshape stops making
progress.  At that point a destination stripe has STRIPE_EXPANDING set
and R5_Expanded on all of its data blocks, but not STRIPE_EXPAND_READY.

reshape_request() sets STRIPE_EXPANDING on a destination stripe first,
and then zeroes the blocks that are beyond the end of the old array and
sets R5_Expanded on them.  A source stripe that was read for the previous
call can hold data for this stripe too.  If raid5d handles it at that
time, handle_stripe_expansion() copies its block, does not see the
R5_Expanded of the zeroed blocks yet, and leaves STRIPE_EXPAND_READY to
whoever copies the last one.  When it was the last one, nobody does.

Set STRIPE_EXPANDING only after the zeroed blocks are marked.  If
handle_stripe_expansion() comes earlier it skips the stripe, as it does
when the stripe has not been requested, and the source stripe is handled
again because reshape_request() asks for it after that.

The flags are used without a lock, so add the barriers as well.  Who sees
STRIPE_EXPANDING has to see the marks of the zeroed blocks, and when two
threads copy the last two blocks, one of them has to see both.

The test stopped 15 times in 371 runs, and with this change it did not
stop in 200.  With a 0.2 ms delay after the set_bit() it stopped in the
first run on all of 15 boots, and with the same delay and this change it
passed 60 runs.

Fixes: ccfcc3c10b2a ("[PATCH] md: Core of raid5 resize process")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
The case of two threads that copy the last two blocks was found by reading
the code.  I have not reproduced it.

 drivers/md/raid5.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57..e23ae33 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4707,6 +4707,12 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 
 			set_bit(R5_Expanded, &sh2->dev[dd_idx].flags);
 			set_bit(R5_UPTODATE, &sh2->dev[dd_idx].flags);
+			/* Another thread can copy a block to this stripe now.
+			 * One of the two must see that all are there.  This
+			 * also pairs with reshape_request(): the marks of the
+			 * zeroed blocks are read after STRIPE_EXPANDING.
+			 */
+			smp_mb__after_atomic();
 			for (j = 0; j < conf->raid_disks; j++)
 				if (j != sh2->pd_idx &&
 				    j != sh2->qd_idx &&
@@ -6633,7 +6639,6 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 		int skipped_disk = 0;
 		sh = raid5_get_active_stripe(conf, NULL, stripe_addr+i,
 					     R5_GAS_NOQUIESCE);
-		set_bit(STRIPE_EXPANDING, &sh->state);
 		atomic_inc(&conf->reshape_stripes);
 		/* If any of this stripe is beyond the end of the old
 		 * array, then we need to zero those blocks
@@ -6654,6 +6659,14 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 			set_bit(R5_Expanded, &sh->dev[j].flags);
 			set_bit(R5_UPTODATE, &sh->dev[j].flags);
 		}
+		/* A source stripe that the previous call asked for can have
+		 * data for this one too, and handle_stripe_expansion() may be
+		 * looking for it already.  The last block to be copied sets
+		 * STRIPE_EXPAND_READY, so the zeroed ones have to be marked
+		 * before it finds this stripe.
+		 */
+		smp_mb__before_atomic();
+		set_bit(STRIPE_EXPANDING, &sh->state);
 		if (!skipped_disk) {
 			set_bit(STRIPE_EXPAND_READY, &sh->state);
 			set_bit(STRIPE_HANDLE, &sh->state);
-- 
2.54.0 (Apple Git-157)


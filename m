Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314278;
	b=SxFz8bNann/oSDPTtrNOJ+gdoQfiZ/Z8o8de9G57EpYURDn9QuUO8SRf1UfjLY2m3Gdg
	 JVBix0SUPwJv4d1QVvr4+9F3qYQmL8ZOnX232CkMLOAFaWVxqb0oGsChQ/0SYzyU65CDn
	 3MXn22dB3XLqfyi0WBPhOenmKzT+EkCxFkQQW1tOWHrBpQOqZ8Yjbpva74ZlEuMezu89N
	 oSLhS3h5novf0t+oAB5B+BJdfX/spaqRRsaUbH69ikIHONeoR8qPjHg7tBTnX3+VB6TS2
	 PLI3YaWygDyvbtZlz2oGGsbj4PMPrzHwAZTxKakZf/J5Li53QTaErzexnCxZ6Md7ymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314278;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G7b1lH7bvXev1yYJlyRaiHWDe73wh8YBui4c/SAHvps=;
	b=ME7UYzo1PhcsiXp11L1lrorxKTpXxyOFH+yOyl1vR7hdUaMtNCkWs+87mq0lF/m2EDJ0
	 eohi8YpgdxDPF+c4BbLz5YYD0TVPzu50A1IvIFCsRxI4h/SQKVC0/L3iy8FWx8cj6GMGq
	 ShkwrkHTj8FaVvBE6j1njvX4UC/7UrZxGha2623O5g18jH+ew5PSaGcoNL7qmfM9yJWZD
	 eCZSwBXGzdM5r5/v7UiLklHmwoFa6fQ9zYApOihZpWYVIFdrARqMxx9ZVPcJL/IUBKvAB
	 hRfHgtlppCpN44l9V68VNMC+34tSAehWeUK2fbMWivhdHgX9GQnWWDZyyH2dfUlnuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=nEvBNm6H;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41F78606A31F;
	Sat, 26 Dec 2026 19:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=nEvBNm6H
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id D0B5FC9313; Sun, 27 Dec 2026 04:44:35 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798314275;
	bh=emqyuMiWKaCYy9EYd2eegez8F0kvLM4DoGq1I2hWSr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nEvBNm6HyWTyS0VokIA5PN8NP1FjD/9sagyEDX1Bjs1BQOwqc+5dB6QcJuYzDiqj9
	 ghi0SgO+WHl6oq/12kcT/OkPZbyAG2NaDf3CPbQDo/jDWjhqsZHNygNMkojjpwqfkP
	 c+G2T0IuAeT68ynETXtPy1/izw7ZGh/NVJFyCMifMVKgv5/RWj9L9dJI8g7zo5wfnK
	 1rlxLD65R6aTEWBQkgQDOQoLjK5zufBjhNYEx5W0V09Iuvq4f2xVEnjd1EGJ0PrDM5
	 XpY3Vc9ewglbzWL+Sk7dNpbSGelMaLr6ITWApMR77nU8DYQ1Of3szpUeOEfwZ+pNzM
	 jQR0/HH4/gqMg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] md/raid5: set STRIPE_EXPANDING after the zeroed blocks are
 marked
Message-ID: <20261226-md-raid5-expanding-2@snowrabbit.org>
Date: Sun, 27 Dec 2026 04:44:34 +0900
In-Reply-To: <20261226-md-raid5-expanding-1@snowrabbit.org>
References: <20261226-md-raid5-expanding-1@snowrabbit.org>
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

The test stopped 4 times in 79 runs, and with this change it did not
stop in 80.  With a 0.2 ms delay between the set_bit() and the loop that
marks the zeroed blocks it stopped in the first run on all of 15 boots.
With the delay at the same place, which is before STRIPE_EXPANDING is
set now, it passed 56 runs.

Fixes: ccfcc3c10b2a ("[PATCH] md: Core of raid5 resize process")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: read STRIPE_EXPANDING with test_bit_acquire() in
handle_stripe_expansion(), so that the marks of the zeroed blocks are read
after it.  The barrier after the copy is now only for two threads that
copy to the same stripe.  The numbers of runs are from a new test of this
version.

What the barriers are for was found by reading the code.  I have not
reproduced it.

 drivers/md/raid5.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57e..ed9c8cbe 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4691,7 +4691,10 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 				 * get requested, we will try again
 				 */
 				continue;
-			if (!test_bit(STRIPE_EXPANDING, &sh2->state) ||
+			/* Pairs with reshape_request(): the marks of the
+			 * zeroed blocks are read after STRIPE_EXPANDING.
+			 */
+			if (!test_bit_acquire(STRIPE_EXPANDING, &sh2->state) ||
 			   test_bit(R5_Expanded, &sh2->dev[dd_idx].flags)) {
 				/* must have already done this block */
 				raid5_release_stripe(sh2);
@@ -4707,6 +4710,10 @@ static void handle_stripe_expansion(struct r5conf *conf, struct stripe_head *sh)
 
 			set_bit(R5_Expanded, &sh2->dev[dd_idx].flags);
 			set_bit(R5_UPTODATE, &sh2->dev[dd_idx].flags);
+			/* Another thread can copy a block to this stripe now.
+			 * One of the two must see that all are there.
+			 */
+			smp_mb__after_atomic();
 			for (j = 0; j < conf->raid_disks; j++)
 				if (j != sh2->pd_idx &&
 				    j != sh2->qd_idx &&
@@ -6633,7 +6640,6 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 		int skipped_disk = 0;
 		sh = raid5_get_active_stripe(conf, NULL, stripe_addr+i,
 					     R5_GAS_NOQUIESCE);
-		set_bit(STRIPE_EXPANDING, &sh->state);
 		atomic_inc(&conf->reshape_stripes);
 		/* If any of this stripe is beyond the end of the old
 		 * array, then we need to zero those blocks
@@ -6654,6 +6660,14 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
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

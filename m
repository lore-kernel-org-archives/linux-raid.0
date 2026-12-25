Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161945;
	b=z+/6GTsqxPT0vhSWr8nzPQ5Ft3iHs5LFZ+EYFJHq9qMUBQzIPomx46m4k1ZVymgHgjDU
	 Yb1AMMoEtHxljiRZN2lizHl2lrvtKISg24QaOO7LFyFl8Quf7bOJ7rmnET76U94Tnk00c
	 gDj9xxUCQrhQM0NJtBYRpUehxZ95Y8h8hzDBESsQ7n2fVKQjcqm4LOGjQyrMNoRzwAgyz
	 wkhBI/xgUG20+AngZvvn5TxTfoClaraHVk05HlTyscu47ZIIUElny+aisxldnDFBRk6Hb
	 MdRSHYwMGvoj09M2YJZ0SS+mp+LuM2+4RFL76uAfaIZ9uK1HKHz9sXGCjo0rDNEHfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161945;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=21KuTPy1SOJnU6PRTF3yFMYgcasV3yyJAmccoee9sOY=;
	b=4Xz/w6qnXgpSzYkOqtQvr5mpIqbHtXemcUvPZwq504txfLmsuY9/hnMqkoDQK1JcJWII
	 hn7VVc/UcEVbAc04BXlzUoQjSo5YUt8L8wCJjXwYivkZy764zjHhbKNHv1silpsCeQkmb
	 h1+r7flab8yvrIWeqzgbv/TlZCD2Io6moFh521KBCNe90tiilxjOUEfNG4EgIzBSK+4w3
	 SgKZBrLS9Ta1I8k8ERyiGnmgnwe802ehJX+ntqygqWPLXPxNyjmwjM0mK2F4blr5PR3Kc
	 lpWQz8Bbxe/Akc1mH27GobCLcrQfMtQqe3Lbq8fuDd1o9BjJBX/x5O/K/fJpPLw9grg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=p53RIk9G;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B433606A320;
	Fri, 25 Dec 2026 01:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B433606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=p53RIk9G
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 57B26C935A; Fri, 25 Dec 2026 10:25:43 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161943;
	bh=lcQ4yuopTxcc++48F9/aNnU2L62L+Sw0mjd3+Dg4enc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p53RIk9GdNe6WpwwEib6ObVa531wZQVNDgLorRvJj2CvRJ0X8spb1UV6QWgIVv+Iq
	 I3qOTwYo5OpqDzr49b1lo+patMYkQ/dOk4Jq1MWP2gX7Kfg2PaFwx35GeNeBlhsTuL
	 zMpEPRm9VKzazOYwGuiJQcd84qZisup5zk4UNSSbuBvrmIuI+Gmw0bNauBFdX4WoMZ
	 0raNuqndvDu5csmqleOYZiMRMy+H9sLFPEQWQpN+3qxlhPOdAy1ohvxCHmr0Qb0GO9
	 qv9oCAZqWHM/YEsuB3fUMhg2vm3VxztQhGnaO2kFr9XlhWkaJO1Weimoabghe6N/vV
	 zlUYyeMZ61hTg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Amy Chiang <amychiang@qnap.com>,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 1/3] md/raid5: set min_offset_diff when a reshape is started
Message-ID: <20261225-md-raid5-reshape-1@snowrabbit.org>
Date: Fri, 25 Dec 2026 10:24:08 +0900
In-Reply-To: <20261225-md-raid5-reshape-0@snowrabbit.org>
References: <20261225-md-raid5-reshape-0@snowrabbit.org>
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

reshape_request() has to update the superblocks before it overwrites
data that the recorded reshape_position still says is in the old layout.
To know when that is about to happen it uses conf->min_offset_diff, the
distance the data moves on the devices.  That is only calculated in
raid5_run().  It is right for a reshape that is continued when the array
is assembled, but a reshape that is started on a running array uses what
raid5_run() saw before the new offsets were set, normally 0.

With 0, reshape_request() decides that the kernel cannot make this safe
and that user space must have a backup, and leaves the superblocks to
the update that is done every 10 seconds.  When disks are added this
only lasts for the first few stripes, until the reads are far enough
ahead of the writes.  When the number of data disks stays the same it
lasts for the whole reshape.  But when mdadm can move the data offset it
makes no backup, as none should be needed.

If the machine stops before the next update, the reshape continues from
the old position on the next assembly and reads blocks that already hold
the new layout.  Nothing is reported.  Growing a 3 device RAID5 with 64K
chunks to 4 devices can lose the first 256K of the array this way.
Killing a guest while the chunk size of a 66M array was changed from 64K
to 128K left up to 65M of it wrong.

Do the calculation in raid5_start_reshape() as well, as
raid10_start_reshape() already does.

The next two patches belong with this one.  By calculation, a few unusual
geometries are safe today only because the offset is taken as 0.

Fixes: b5254dd5fdd9 ("md/raid5: allow for change in data_offset while managing a reshape.")
Reported-by: Amy Chiang <amychiang@qnap.com>
Closes: https://lore.kernel.org/linux-raid/CAJtTb3GYuEL-tco3Uy7L0G3ssTFez3=Qwghd5DzqTU5y-snh3Q@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid5.c | 50 ++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57..b2c02e8 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8127,6 +8127,33 @@ static int raid5_set_limits(struct mddev *mddev)
 	return queue_limits_set(mddev->gendisk->queue, &lim);
 }
 
+/*
+ * How far the data moves on each device in a reshape.  The devices can differ,
+ * so take the least favourable one: the one where the writes to the new layout
+ * are nearest to the reads from the old one.
+ */
+static long long raid5_min_offset_diff(struct mddev *mddev)
+{
+	struct md_rdev *rdev;
+	long long min_offset_diff = 0;
+	int first = 1;
+
+	rdev_for_each(rdev, mddev) {
+		long long diff;
+
+		if (test_bit(Journal, &rdev->flags) || rdev->raid_disk < 0)
+			continue;
+
+		diff = rdev->new_data_offset - rdev->data_offset;
+		if (first ||
+		    (mddev->reshape_backwards ? diff < min_offset_diff :
+						diff > min_offset_diff))
+			min_offset_diff = diff;
+		first = 0;
+	}
+	return min_offset_diff;
+}
+
 static int raid5_run(struct mddev *mddev)
 {
 	struct r5conf *conf;
@@ -8135,8 +8162,7 @@ static int raid5_run(struct mddev *mddev)
 	struct md_rdev *journal_dev = NULL;
 	sector_t reshape_offset = 0;
 	int i;
-	long long min_offset_diff = 0;
-	int first = 1;
+	long long min_offset_diff;
 	int ret = -EIO;
 
 	if (mddev->resync_offset != MaxSector)
@@ -8144,25 +8170,10 @@ static int raid5_run(struct mddev *mddev)
 			  mdname(mddev));
 
 	rdev_for_each(rdev, mddev) {
-		long long diff;
-
-		if (test_bit(Journal, &rdev->flags)) {
+		if (test_bit(Journal, &rdev->flags))
 			journal_dev = rdev;
-			continue;
-		}
-		if (rdev->raid_disk < 0)
-			continue;
-		diff = (rdev->new_data_offset - rdev->data_offset);
-		if (first) {
-			min_offset_diff = diff;
-			first = 0;
-		} else if (mddev->reshape_backwards &&
-			 diff < min_offset_diff)
-			min_offset_diff = diff;
-		else if (!mddev->reshape_backwards &&
-			 diff > min_offset_diff)
-			min_offset_diff = diff;
 	}
+	min_offset_diff = raid5_min_offset_diff(mddev);
 
 	if ((test_bit(MD_HAS_JOURNAL, &mddev->flags) || journal_dev) &&
 	    (mddev->bitmap_info.offset || mddev->bitmap_info.file)) {
@@ -8863,6 +8874,7 @@ static int raid5_start_reshape(struct mddev *mddev)
 			return i;
 	}
 
+	conf->min_offset_diff = raid5_min_offset_diff(mddev);
 	atomic_set(&conf->reshape_stripes, 0);
 	spin_lock_irq(&conf->device_lock);
 	write_seqcount_begin(&conf->gen_lock);
-- 
2.54.0 (Apple Git-157)

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205130;
	b=O+vOkVFDRTGoMbnCV4QZfofnlzKk/ZdVyu5EFrl6GVNBWuejDF2H0ua4uLEdtH+zisUe
	 O4VFx9EacWj6gWOnMFfQfimqScuiwTWIHb+NgDQZhIPNHPXyiA+hsfPLpSTPYF8gBZCh/
	 zjpLe0/zOyTCNSh5KnQAI86Ye/Ihi6o6qlOUaGLNsGdW9v9gPm3FQXjaYlXQCG1VcOVrO
	 iUhKQ1d5dBUwgbbRM0X4Izpl3VlWOtP9vTr4av2ZQHv6Z2k/rJX/tq9En5LBlDuiI2B1X
	 EAdSEbUZR2HG+yHPNDxiMonpWvHEvCG2ICUh35nmiqMTxly8eCfI0P0s/6AoeOvYRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205130;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTDC/XvRI3ezUoC5QGI2D/l3PfzyRkvIVgnyxAuAJ9c=;
	b=eedFH4LwastBAaahy5oTkNsZ7o6o70ryvM2N/gg+j4iOwY1xInyW0Isecks7ZDtMbNvS
	 5aPlCpFe6MbICX1HOUlUDj/s9kXPBXKjjF4KuoFeyHCKivnJYR0DlnaZDezl+MpAEsVg9
	 LT7mAiDSLFrV7uLKLkx7yoeJcWTCty/Azj9dCKvv5RmTnKAm6kL9zFKNykrmP5K1Nt11+
	 GOrn6ZqqkiPEpIhxb8a934YXf5uXccJwhPwZUPTqD5+XTZmYIcf+6fxDuBMnCzkIWC+MM
	 c59PDo0lKE9eCv17HExNPIp5tgl0ecalIAFpAfGfGSkNa+b5f/XASnirKQDMIwxDw4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=nlxVtqhU;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59D6606A339
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 23:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59D6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=nlxVtqhU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797205127; x=1797464327;
	bh=XTDC/XvRI3ezUoC5QGI2D/l3PfzyRkvIVgnyxAuAJ9c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=nlxVtqhUfpT22ICiI6jonVeAJ8G3oxWfg2CTUZJ8CkEqSgmLIm1ysIGhzdfaY1GSR
	 lh9kcBbLE5JkXYLF0/p1zxvCDSdXZ3Iik8GFqdyB7/Ij3CW67q7pHyVYccFT80HS+4
	 fb6dLOyD7lnmJnEDL541vTlRm6/lkn0RzSX7YqsKcyBlcYphrm+Qz64/r01rEszCiA
	 xvyX0bg+8H/BCbiZK1yy1XU9vX++auWUz5PY5KLoiQePMs35yz6X9vbi0M+lZouib3
	 5ThNNK8YxYgtlI5KdK0fMZrFUBfeystZJJ2cfqPTIMRYzBPlNy3xWgfHGABqZQ4/C4
	 j21/xJysqiNDw==
X-Pm-Submission-Id: 4jnfs152Csz2ScP3
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	Shaohua Li <shli@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] md/raid10: don't take a recovering member as the resync source
Date: Sun, 13 Dec 2026 23:38:34 +0000
Message-ID: <20261213233835.1407453-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233835.1407453-1-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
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

A power failure during a recovery can leave the array dirty. At the
next assembly the recovering member keeps its slot, without In_sync
and with the recovery offset from its superblock. This holds for a new
spare and for a member re-added with a write-intent bitmap. md resyncs
a dirty array before it recovers, so raid10 resyncs with the member in
its slot.

The resync reads every copy of a row whose member is present, not Faulty
and has no bad block there. sync_request_write() takes the first copy
that read without error as the source, and overwrites every copy that
differs from it. When the recovering member holds the first copy of a
row past its recovery offset, its old content overwrites the other copy.
For a spare:

  assembly after the power failure
    array dirty, so md starts with a resync
    spare in its slot, not In_sync, recovery_offset from the superblock
  resync, every row past the recovery offset
    raid10_sync_request(): reads the spare and the surviving copy
    sync_request_write(): fbio = read from the spare,
      overwrites the surviving copy with its data
  recovery
    skipped, the resync cleared conf->fullsync
    the spare becomes In_sync

Every such row then reads back the spare's old content from both
copies, and md reports the array in sync. For a re-added member, the
resync covers only the regions its bitmap marks dirty. The surviving
copy gets the member's old content there.

read_balance() never reads a member that is not In_sync above its
recovery_offset, and raid1_sync_request() only writes to such a member.
Apply the same rule in sync_request_write(): such a copy is never the
source, and it is overwritten with the source. The resync then
rewrites the recovering member as well.

A member that fails during the resync loses In_sync too. For a Faulty
member, compare its copy with the source, like before.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: don't overwrite a Faulty member by the new rule (Sashiko). Test:
2-member array, one member failed at 12% of a repair. With equal
copies, v1 wrote 8192 sectors to the failed member, md-7.5 and v2
wrote none.
v1: https://lore.kernel.org/linux-raid/20261205190740.1519480-1-mc@raidlab.org/

6.12+ because 4b10a3bc67c1 ("md: ensure resync is prioritized over
recovery") made the bug reachable. In the tests below, its parent
loses nothing, and 4b10a3bc67c1 loses the same as md-7.5.

Reproduced on md-7.5 with null_blk members that have a volatile cache:
RAID10 near=2 over 4 members with 126 MiB of data, and a power-off of
the members after a 4 KiB write at 31% of a recovery. With a spare
added after a failed member, 86 of the 126 MiB read back wrong after
the assembly. The same happened with a write-intent bitmap and with a
member re-added with a bitmap. The far=2 layout lost 46 MiB. With this
patch, all data read back intact in every case.

One case changes. A member fails during the resync after its read of a
row succeeded, and the other copy failed to read. md-7.5 rewrites the
other copy from the failed member. With this patch the row can have no
source, and the read error stays.

 drivers/md/raid10.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 68f42cad32a5..fc5378a8e850 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2292,6 +2292,19 @@ static void end_sync_write(struct bio *bio)
 	end_sync_request(r10_bio);
 }
 
+/*
+ * A member that is not In_sync holds valid data only below its
+ * recovery_offset, see read_balance().
+ */
+static bool sync_copy_valid(struct r10conf *conf, struct r10bio *r10_bio,
+			    int i)
+{
+	struct md_rdev *rdev = conf->mirrors[r10_bio->devs[i].devnum].rdev;
+	sector_t end = r10_bio->devs[i].addr + r10_bio->sectors;
+
+	return test_bit(In_sync, &rdev->flags) || end <= rdev->recovery_offset;
+}
+
 /*
  * Note: sync and recover and handled very differently for raid10
  * This code is for resync.
@@ -2320,7 +2333,8 @@ static void sync_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 
 	/* find the first device with a block */
 	for (i=0; i<conf->copies; i++)
-		if (!r10_bio->devs[i].bio->bi_status)
+		if (!r10_bio->devs[i].bio->bi_status &&
+		    sync_copy_valid(conf, r10_bio, i))
 			break;
 
 	if (i == conf->copies)
@@ -2349,7 +2363,16 @@ static void sync_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 		tpages = get_resync_pages(tbio)->pages;
 		d = r10_bio->devs[i].devnum;
 		rdev = conf->mirrors[d].rdev;
-		if (!r10_bio->devs[i].bio->bi_status) {
+		if (!r10_bio->devs[i].bio->bi_status &&
+		    !test_bit(Faulty, &rdev->flags) &&
+		    !sync_copy_valid(conf, r10_bio, i)) {
+			/*
+			 * Not recovered yet: don't compare, write the source
+			 * to it, unless this is a check.
+			 */
+			if (test_bit(MD_RECOVERY_CHECK, &mddev->recovery))
+				continue;
+		} else if (!r10_bio->devs[i].bio->bi_status) {
 			/* We know that the bi_io_vec layout is the same for
 			 * both 'first' and 'i', so we just compare them.
 			 * All vec entries are PAGE_SIZE;
-- 
2.53.0


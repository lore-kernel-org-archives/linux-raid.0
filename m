Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500483;
	b=rENv2k2XuRmEnFEoUG5sxrMf/mPDO31y5akuYRIzRTK83pqL4P+2isSpyu9yK4ue7tDN
	 lwVP5Wkkhu0Z9y97/6r697a1FkhYSyp9zn2Zyt0LO0kGvJicbD4nisO488ZW6nlXZ8i42
	 itPk7OcWQxiEJOewRiSb1AgXfe9cmgxM2GLXOm/3C1qzVzPIveJM10uudr8x/rzxR03Rz
	 CoSA7t7MTzPivnewDXcXmNot89sx43fwj4Bq+eqZYU4kIWXAGEmK6rbyUZDf22FBUkT2E
	 toGbZemNGZ6EzAVy+gqWY1ox1WpMM7uFhpmB3C0EzTEo+iSbtiRQ0U+xQhpMRA9b9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500483;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+lHOzSTWrqdd097kAzaaIlR4wBzkgIXovwV+eBht7mU=;
	b=TgaXqQGqXl7DkUT7fu5glSE7mcTN8ujZs5DpHVyp9uMB3jx5do29nVhHy7b4hhL78Pvm
	 kLOK2cRItMY3gtOOotcaNU4DxoYh6agyg1D+b6xlaqqFHL8Cz5TW4RJ0SXyBmGmiaiBei
	 cafhZeybIs+4RCXxSxPdA/He3AAyzAG5AEQLqU31NmdFL7LFytRftXE+J/qYjUXvigmef
	 Mr0JQ2OuXEF2h6wjEMIMIAgxdaznE6UXEvbygxCS+YFgUwP+5KXJwB01U0AVnuyr31Lyg
	 rljcbn2/sissgmOeb/+2ZmDplZAPWjR5/lQ1lqzkY7T3dOX+nJ8c/DhnzYkRdFqpREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=lz7XLWC0;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D870606A31D;
	Thu, 17 Dec 2026 09:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=lz7XLWC0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797500479; x=1797759679;
	bh=+lHOzSTWrqdd097kAzaaIlR4wBzkgIXovwV+eBht7mU=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lz7XLWC0y8f9E7K14v5GGP//iqkxD3VirK9go4r/2L0q2OazxhFrp83dbSyxeCONn
	 WsVQ3Nq/U1o5nQ8mqrxFZMEKydlrKXwxqxnqGcyP4O8l0IuSaV6IYbG4R7TApvkFD9
	 qrxJNfQfwD4u3/cLTXbrwtikjku3XeiIjRZ7z3K2MceOm0jbvOknNHurshm7jHAPYP
	 JNXL9+XpyBorn+s28UBfROFttYEc/F13g5ouQUkecRYDZ0HiYnGz4IgYF5flPSircM
	 2+QZhCPJ+KsVp0eqpfeXXP3ROIGWy0PtglmwaT8NMykEumhG8+ONghj9eDcnb1JZjI
	 LcvPUtuByKbjQ==
X-Pm-Submission-Id: 4jqm4p6Zzdz2ScNZ
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md/raid1,raid10: fail held writes when the array fails
Date: Thu, 17 Dec 2026 09:40:46 +0000
Message-ID: <20261217094046.1397909-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

raid1 and raid10 hold a write that failed on one device until the
superblock records that device as faulty.

If the superblock write then fails on the last working device, the
error handler sets MD_BROKEN, keeps that device In_sync and requests no
new superblock update. md_update_sb() clears MD_SB_CHANGE_PENDING, and
the held write completes with success. No superblock records the failed
device. After a restart, both devices assemble as in sync with the same
event count, and the array is dirty. The resync copies the first device
to the other one. If the write failed on the first device, its old data
replaces the only new copy, and reads return the old data without an
error.

Fail the held writes when MD_BROKEN is set. dm-raid does not reject
writes when MD_BROKEN is set, so leave it unchanged.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 55ce74d4bfe1 ("md/raid1: ensure device failure recorded before write request returns.")
Fixes: 95af587e95aa ("md/raid10: ensure device failure recorded before write request returns.")
Cc: stable@vger.kernel.org # v5.19+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: sent on its own, no code change. The commit message now says what
the restart does. v1 was 1/8 of
https://lore.kernel.org/linux-raid/20261127003231.1180197-1-mc@raidlab.org/

The check runs when the held write is released, after the superblock
update has finished. If the last device fails later, its superblock
already records the first failure, and it has the data. So there is no
window between the check and the failure here.

Reproduced on md-7.5 in a VM with RAID1 and RAID10 over 2 devices (dm
on brd). The write of one block fails on one device (on that block, or
on the whole device), and the superblock writes of the other device
fail. The array is then stopped, assembled without the errors, and
resynced. Without this patch, the write completed with success. When
it had failed on device 0, the block read back the old data (RAID1 and
RAID10, with and without a bad block log). When it had failed on device
1, the block read back the new data. With this patch, the write failed
with EIO in all cases.

Prepared with help from an LLM.

 drivers/md/raid1.c  | 8 ++++++++
 drivers/md/raid10.c | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 95f2d78e434e..f249690fa17f 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2629,6 +2629,14 @@ static void raid1d(struct md_thread *thread)
 			list_del(&r1_bio->retry_list);
 			idx = sector_to_idx(r1_bio->sector);
 			atomic_dec(&conf->nr_queued[idx]);
+			/*
+			 * If the array failed while this write was held, the
+			 * failed copy might not be recorded. Fail the write,
+			 * except for dm-raid.
+			 */
+			if (!mddev_is_dm(mddev) &&
+			    test_bit(MD_BROKEN, &mddev->flags))
+				clear_bit(R1BIO_Uptodate, &r1_bio->state);
 			if (test_bit(R1BIO_WriteError, &r1_bio->state))
 				close_write(r1_bio);
 			raid_end_bio_io(r1_bio);
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..da6062d29b31 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2943,6 +2943,14 @@ static void raid10d(struct md_thread *thread)
 						   retry_list);
 			list_del(&r10_bio->retry_list);
 
+			/*
+			 * If the array failed while this write was held, the
+			 * failed copy might not be recorded. Fail the write,
+			 * except for dm-raid.
+			 */
+			if (!mddev_is_dm(mddev) &&
+			    test_bit(MD_BROKEN, &mddev->flags))
+				clear_bit(R10BIO_Uptodate, &r10_bio->state);
 			if (test_bit(R10BIO_WriteError,
 				     &r10_bio->state))
 				close_write(r10_bio);

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0


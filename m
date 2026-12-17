Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496268;
	b=BnoOWwQuuJFQginDfd/vgFUjxYDarVMlZ+71D/04jOkJ5UGfncvaT9iG48moUkhlSVug
	 kzhRp9tCGWCn4hckTniQmD0hWo3jcpkG6DWV9CDWZBQJZZhXHomN+HWBLwapXDCW7QFEy
	 m4gqwQNXpL0N/642loXi9WN5AXx6Zhk/PW7kP1QS6WWPimWyoGIlVDAu+hnsSce0ZwnQu
	 zCQkiJXILVLVVR5weBknaurtFzddgdh88uvWsFUVW4kj0bK8eW6SRyJNRe7QEZNpz0tXN
	 x4v5YwlnSfc9Autp69SMrbdHcbtBEAWiuRWjYjtKHJWm3vxaQxGax2J7fV9n9Asb8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496268;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=98D8XmPHYJHyMziFn9RcewbSseqSsnDQWhghbJW4b/8=;
	b=Wqcp31p1WRztORt6o4k5AuRZbPhzU2ndsD0P41xUU7nzHsFKVVWjzVhXXxPZgiKnR+v4
	 5BD1TXTaMHKT8KCWOlrcWDnphenyPNZCemkxf97lsd2+04rUKXU3I5R9H1ChQfGxffyr4
	 3oNhSxG+GuFacFRnNjL5EB6To+vyl5f7A4GNRt8ZLrngTItsPBgnNCBnsExuSWww+MlCP
	 IaOrBml4x85NWNbvQ0Ab6BjBbcAdBeaRPoKf46q1BO6c2G4BSXD9R1RMOBXMobIXCwiIk
	 MD80G0FC8itMzeKkEkMMhNjOuWYFvdLJnyNcI0ubRTTX9niclMC3+Y+K6IKPVX4TZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="MdbyPy0/";
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451D4606A329
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 08:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451D4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=MdbyPy0/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797496264; x=1797755464;
	bh=98D8XmPHYJHyMziFn9RcewbSseqSsnDQWhghbJW4b/8=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MdbyPy0/ZkLsiqMzn7uzsp8VgGv+8YGTePK+KE8xZ9xUjqB36P/MRLQPocCzayqNT
	 Pd3qUOaq411C42V6yrkCXKavgdrnruEenWR066LpzVCwRYIsl98QX+CPViG/xdxxQj
	 AnjpeAjz4vIo6wcG/yQEYZ1AYjzD31/uaM3pKZRjEJpUM3lY1TeHdXDW7ZCxA4i/2g
	 HGgtAtVp629tKuKFlLmOOePg7iLFpESrjmzv42pUCkqR6MUpwpNmUiagn0sMllySCg
	 zxz++0W+SmKJeJ96IJUCk4cwGA5EeezPnGcnU3phrTKuNlaxW3SUn7tZs6zpkr0xml
	 +OsNKq08cY90w==
X-Pm-Submission-Id: 4jqkWm2FSBz1DF55
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Yufen Yu <yuyufen@huawei.com>,
	Shaohua Li <shli@fb.com>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md/raid1,raid10: hold writes that fail on a faulty device
Date: Thu, 17 Dec 2026 08:30:14 +0000
Message-ID: <20261217083014.1396573-1-mc@raidlab.org>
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

If a device is already Faulty when a copy of a write fails on it, the
end_io does not hold the write. The write completes at once with
success from the other copy, before the superblock records the failure.
This happens to writes in flight when another write fails the device,
to writes that raid1_submit_write() fails on a Faulty device, and with
failfast, where md_error() runs in the end_io.

If the system crashes or loses power before the superblocks record the
failure, the failed device is In_sync again after the restart. Reads
can then return its old data in place of the acknowledged write, and a
resync can copy that old data to the other devices.

Hold these writes too, but skip narrow_write_error() for a Faulty
device. The "end bio when the device faulty" commits avoided these
retries.

Found while analyzing a FuzzyRAID finding.

Fixes: eeba6809d8d5 ("md/raid1: end bio when the device faulty")
Fixes: 7cee6d4e6035 ("md/raid10: end bio when the device faulty")
Fixes: 212e7eb7a340 ("md/raid1: add failfast handling for writes.")
Fixes: 1919cbb23bf1 ("md/raid10: add failfast handling for writes.")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: sent on its own, no code change. The second paragraph of the
message is new, and the stable tag has no version range. v1 was 5/8 of
https://lore.kernel.org/linux-raid/20261127003231.1180197-1-mc@raidlab.org/

Reproduced on md-7.5 in a VM, 2-device raid1 on dm devices: a write
fails on device 0 after md failed device 0, and both devices are cut
off before the superblocks record the failure. Without this patch the
write completes and reads back old after the restart, in 2 of 2 runs
without a bitmap and 6 of 6 with one. With this patch it waits for the
record in all runs. The script is available on request.

In the bitmap case the devices still differ with this patch alone
(mismatch_cnt 128). Mykola Marzhan's patch [1] fixes that part. With
[1] alone, its resync copies device 0's old data over the write (6 of
6 runs). With both, the write waits and mismatch_cnt is 0.

Prepared with help from an LLM.

[1] https://lore.kernel.org/linux-raid/20261213193139.515148-1-mykola@meshstor.io/

 drivers/md/raid1.c  | 16 ++++++----------
 drivers/md/raid10.c | 20 ++++++--------------
 2 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 95f2d78e434e..ecca377bf0b8 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -493,16 +493,10 @@ static void raid1_end_write_request(struct bio *bio)
 		}
 
 		/*
-		 * When the device is faulty, it is not necessary to
-		 * handle write error.
+		 * Hold the write until the superblock records the failure,
+		 * also on a Faulty device.
 		 */
-		if (!test_bit(Faulty, &rdev->flags))
-			set_bit(R1BIO_WriteError, &r1_bio->state);
-		else {
-			/* Finished with this branch */
-			r1_bio->bios[mirror] = NULL;
-			to_put = bio;
-		}
+		set_bit(R1BIO_WriteError, &r1_bio->state);
 	} else {
 		/*
 		 * Set R1BIO_Uptodate in our master bio, so that we
@@ -2537,7 +2531,9 @@ static void handle_write_finished(struct r1conf *conf, struct r1bio *r1_bio)
 			 * errors.
 			 */
 			fail = true;
-			narrow_write_error(r1_bio, m);
+			/* No retries on a Faulty device */
+			if (!test_bit(Faulty, &conf->mirrors[m].rdev->flags))
+				narrow_write_error(r1_bio, m);
 			rdev_dec_pending(conf->mirrors[m].rdev,
 					 conf->mddev);
 		}
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..28bf496e9a26 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -473,7 +473,6 @@ static void raid10_end_write_request(struct bio *bio)
 	struct r10conf *conf = r10_bio->mddev->private;
 	int slot, repl;
 	struct md_rdev *rdev = NULL;
-	struct bio *to_put = NULL;
 	bool ignore_error = !raid1_should_handle_error(bio) ||
 		(bio->bi_status && bio_op(bio) == REQ_OP_DISCARD);
 
@@ -505,17 +504,10 @@ static void raid10_end_write_request(struct bio *bio)
 			}
 
 			/*
-			 * When the device is faulty, it is not necessary to
-			 * handle write error.
+			 * Hold the write until the superblock records the
+			 * failure, also on a Faulty device.
 			 */
-			if (!test_bit(Faulty, &rdev->flags))
-				set_bit(R10BIO_WriteError, &r10_bio->state);
-			else {
-				/* Fail the request */
-				r10_bio->devs[slot].bio = NULL;
-				to_put = bio;
-				dec_rdev = 1;
-			}
+			set_bit(R10BIO_WriteError, &r10_bio->state);
 		}
 	} else {
 		/*
@@ -560,8 +552,6 @@ static void raid10_end_write_request(struct bio *bio)
 	one_write_done(r10_bio);
 	if (dec_rdev)
 		rdev_dec_pending(rdev, conf->mddev);
-	if (to_put)
-		bio_put(to_put);
 }
 
 /*
@@ -2883,7 +2873,9 @@ static void handle_write_completed(struct r10conf *conf, struct r10bio *r10_bio)
 				rdev_dec_pending(rdev, conf->mddev);
 			} else if (bio != NULL && bio->bi_status) {
 				fail = true;
-				narrow_write_error(r10_bio, m);
+				/* No retries on a Faulty device */
+				if (!test_bit(Faulty, &rdev->flags))
+					narrow_write_error(r10_bio, m);
 				rdev_dec_pending(rdev, conf->mddev);
 			}
 			bio = r10_bio->devs[m].repl_bio;

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0


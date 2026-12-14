Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240797;
	b=C/zURIUObZ2rRAjTiVBYUrpuAxZUrZIvh75IPhIBRTLPL/g2ru7Gn1RxVe4vUt6ty6Eu
	 C/mxx67HbNt+B27wJ6A2bimmJvACwiNuWdwAkHs36RV1B+oP1xZzyfeC0AUK8+tAb2stF
	 +X7c8326uK30/FYZb7Z2ZXP8czG2+gokGvAwVCrff+5pxLZbwpWXUXXXJDBLY4JMm3+6W
	 erN9qbUSquKR+4IQbH3ruKtHjKQ1CSqWk2g3TMN8PFVYI9TD30UovLZ5LBmZcgh6ax0qB
	 XJpvsNIwLYn1jXFC7iAEYDVLDogxJS8RLJuGq6jxx5lDsuLgdD99qB+di5/faO9IhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240797;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOlYi+JGqIwg7lN4+3uUCBxnT2E0CAVQoYCRKPnACbU=;
	b=uD719XARMnSUIVW7UdwOT4bza9jHZtKoXGQb3Yfdi07w3b3AoTs6Kg4xijqYecJNNdyw
	 n2j6OKROkzILRrS9OJHrD1WYTNJ2LqcPi9pqK39kCv9KCC/Lmk3Ifu6lAaa4jBdSxfoOq
	 jYnjp+cDlILvF5p+v8AR9+Vc4NgD/OLD+VqBLDiYvCIo5IcK0PAe9+kr1ZHBP+r35ihyu
	 t88B1FqPZ2Ug3vXGbTr+3wwlEsQ6YDSopTNf48yq2sG2kGVJ8Wji7dCTuoeCN7u3EM/QT
	 hC6V1XUtUmEcImLLKxwkyX4MofqTw6knTMM5fF0Tt6aXKy4hNqjW3oytTtXrx7hcW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=cfwEuFPO;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 168AF606A31D;
	Mon, 14 Dec 2026 09:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=cfwEuFPO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=cfwEuFPOQMLgziQZIqiM+PbBeBcrJNFCvJ0VZR0g+/pyTDEMLQCvDd75v19WWl1K/WZCFVOqGl878
	 00x+ipKswC7e2iN5VoQzgMRkmCvwh5l3b8G75jrXnf04+2QfmDdWmrK0eS1U7kwmCvUkEDj9vPjX7c
	 VwUmwymrVfqhnLu4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b1fb7d7a5a-9ce8d;
	Mon, 14 Dec 2026 17:33:12 +0800 (CST)
X-RM-TRANSID:2ee46b1fb7d7a5a-9ce8d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b1fb7d6cdc-2909d;
	Mon, 14 Dec 2026 17:33:12 +0800 (CST)
X-RM-TRANSID:2ee66b1fb7d6cdc-2909d
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neilb@suse.de>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] md: serialize SET_DISK_FAULTY with STOP_ARRAY
Date: Mon, 14 Dec 2026 17:33:08 +0800
Message-ID: <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <179607220165.564818.9943258872613147725@gmail.com>
References: <179607220165.564818.9943258872613147725@gmail.com>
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

md_ioctl() handles SET_DISK_FAULTY on the mutex-free fast path, so it
can race a concurrent STOP_ARRAY: __md_stop() clears mddev->pers and
frees the personality's private data while set_disk_faulty() ->
md_error() still uses it.  The NULL check in md_error() does not help,
as mddev->pers is re-read for each use -- the following
mddev->pers->head.id read dereferences NULL, and the error handler can
run against private data that was just freed.

commit 1ca69c4bc4b1 ("md: avoid taking the mutex on some ioctls.")
moved this ioctl out of the mutex to avoid delays while the mutex is
held for superblock updates -- a concern for the GET_* ioctls, but not
for this rare administrative operation.  Handle it under the reconfig
mutex like the other mutating ioctls.

Fixes: 1ca69c4bc4b1 ("md: avoid taking the mutex on some ioctls.")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/linux-raid/179607220165.564818.9943258872613147725@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
Kyuwon, a run of your reproducer with this applied would be a
welcome Tested-by.

 drivers/md/md.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..c28413c214c3 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -8403,9 +8403,6 @@ static int md_ioctl(struct block_device *bdev, blk_mode_t mode,
 			return -ENODEV;
 		return get_disk_info(mddev, argp);
 
-	case SET_DISK_FAULTY:
-		return set_disk_faulty(mddev, new_decode_dev(arg));
-
 	case GET_BITMAP_FILE:
 		return get_bitmap_file(mddev, argp);
 	}
@@ -8471,6 +8468,10 @@ static int md_ioctl(struct block_device *bdev, blk_mode_t mode,
 		err = hot_remove_disk(mddev, new_decode_dev(arg));
 		goto unlock;
 
+	case SET_DISK_FAULTY:
+		err = set_disk_faulty(mddev, new_decode_dev(arg));
+		goto unlock;
+
 	case ADD_NEW_DISK:
 		/* We can support ADD_NEW_DISK on read-only arrays
 		 * only if we are re-adding a preexisting device.
-- 
2.53.0.windows.1




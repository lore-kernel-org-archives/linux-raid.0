Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205133;
	b=gQEM/YD0ewgAHR78KLF6dXvsGKA6Axp4RaQNAEvE5vz1qaPy+XXUeaXLW2z9WPeuYvJN
	 OiJu86RWo6cmPFJrlP1j+MFxGHdMZHKWjvSX53hG/otHXFeg+ewpD6nQJ6aGop6+1EAY2
	 bF9HcHYDlD1guRMccibeD/qZj6mGWuwORXnKvTMPlQijJZNUEq0esyNE38WMIp2mzI0Me
	 JNRjXci8p1tDVEBWtseY598r26q3KTyOzAICF9xJg+B3zqr57dfG7Ax5nZyQHQSsGPIks
	 3bbYTwiHAqD51xdgVi0rG2gx6hGgPBl0wcGNsZA5TOsa+Z3rR+MQ7TqZsIYZ4FEeI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205133;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fculM0NEkCWdkZm8rEjKBOUZoeL4yb7bx8oebnjVvtY=;
	b=LM8RFlvqJ+DSplvbmIDPoJNhqtl80ASPrf+Ro4XFrFaGgGbS7Sw7JbaUNQIzXAQlsQWw
	 AVmofvyGNht8jTGxSt20jbHxu5Q0IGQzoE4jEvaEeH6XDFh/BaW4VZ9pf3iYcEU5BStjX
	 Jj5qFwV4etCSGGE2C33+sCwuPzNUsruibGnC24GyP174/sKf3dqRGHwQsKj9m5GUM//Ns
	 W6KjcinIu3AWkSBnypcbkkG7PO8Kh7UtcdmHIB7+b7jlixFQAIQ5vtVw9nb30oIawChbo
	 9KWREkN3+8wBpRqTUzKagW8uw7HpYGt7JoY/5hhuLgSOPatc5KfkKzZ/GXYBMoTGgKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dYpCeeaM;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDBC606A685
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 23:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDBC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dYpCeeaM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797205130; x=1797464330;
	bh=fculM0NEkCWdkZm8rEjKBOUZoeL4yb7bx8oebnjVvtY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dYpCeeaM4UUGZ/TYXg3QylS42r060nNo2u4sf/rwCMJ9H2v2E1hujz3ujhvJIFJB8
	 NbrgVEXfE0t2lnBODgw6SnQDqpOzb+h9Yk176IeVoAkaH4BlVNX+tuBhfBaBy5wWYY
	 ZAdeXskrd3Z+2nU8+8oc5HRU/CS8ucTP70DE36sW8Qlh2pV118UI4BBH/qSYc3FkjO
	 J94aOWD6qny039f/ZuWLFAyxdj28uJlMHzVfyohbb6mzl91VnVtUu+ArjpjAuMQ8TE
	 WTsLQQatbJ7UsSoR/2M/9RYKw7+FHJR/Oe4fWK3Ii+U8NiB8hTPoSNbUs/2aWPsZgB
	 LCCrmL6aaoCrw==
X-Pm-Submission-Id: 4jnfs33blJz2ScNl
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	Shaohua Li <shli@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] md/raid10: mark a row bad on a recovering member when no copy is valid
Date: Sun, 13 Dec 2026 23:38:35 +0000
Message-ID: <20261213233835.1407453-4-mc@raidlab.org>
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

When the only valid copy of a row fails to read during a resync,
sync_request_write() finds no source and skips the row. The recovery
that follows can skip the row too. Without a bitmap it skips every row,
because the completed resync cleared conf->fullsync. The recovering
member then becomes In_sync with its old content in the row, and reads
of the row return that content without an error.

Mark the row bad on each recovering member that was read and holds no
valid copy, like fix_recovery_read_error() does. A read of the row then
goes to the valid copy, and fails if that copy still does not read.

Found while analyzing a FuzzyRAID finding.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: new patch.

Reproduced on md-7.5 with 1/3 and 2/3: RAID10 near=2 over 4 members, a
power-off during the recovery of a spare as in 2/3, and a read error on
the surviving copy of one 64 KiB row. After the assembly the row read
back zeros without an error, and no bad block was recorded. md-7.5 alone
also read zeros in the row, within the 86 MiB that 2/3 fixes. With this
patch, the spare has a bad block on the row, and a read of the row fails
with EIO. The tests of 1/3 and 2/3 give the same results with this
patch.

rdev_set_badblocks() fails the member when it cannot record the bad
block. fd4d44c14ff6 ("md: mark rdev Faulty when badblocks setting
fails") added that. A backport to a kernel without that commit needs an
md_error() call on failure.

 drivers/md/raid10.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index fc5378a8e850..c07cfa55dcc0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2337,8 +2337,26 @@ static void sync_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 		    sync_copy_valid(conf, r10_bio, i))
 			break;
 
-	if (i == conf->copies)
+	if (i == conf->copies) {
+		/*
+		 * No valid copy could be read. Mark the row bad on a member
+		 * that is not Faulty and not recovered here, like
+		 * fix_recovery_read_error().
+		 */
+		for (i = 0; i < conf->copies; i++) {
+			struct md_rdev *rdev;
+
+			if (r10_bio->devs[i].bio->bi_end_io != end_sync_read)
+				continue;
+			rdev = conf->mirrors[r10_bio->devs[i].devnum].rdev;
+			if (test_bit(Faulty, &rdev->flags) ||
+			    sync_copy_valid(conf, r10_bio, i))
+				continue;
+			rdev_set_badblocks(rdev, r10_bio->devs[i].addr,
+					   r10_bio->sectors, 0);
+		}
 		goto done;
+	}
 
 	first = i;
 	fbio = r10_bio->devs[i].bio;
-- 
2.53.0


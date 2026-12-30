Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624639;
	b=H/YBXt5NaNVY+7bOVZms4bOq3mGHRpMkDsUH+1ziWF1ZXJLBubRhBzDQDMyCk+ip8ija
	 U4lA/yDKxhBVCNclKoGjMyF8PxOB2JMvgIkRBvvzxwPxVWDPfxMuFSjZ1jAHhtgHq9ijX
	 i+wzJ1lIW1V+PV8e0WmJMqGnHzzZj5QVD7et8Nb9LDNqEDRwST9y2ntq/S6ISWQ7TEYfO
	 aLdM4FQ7onficSjoOfoB0j2Dk9bI9jEMdxLqSQLV53QQzg0bISuE0puLdgiDgrUzo3939
	 S4WHDQNghgIqKBqejRgq09M0xJk+uRYltUNzC2UXnOdlpG5LkvGfT9Y/eN07r4yJcRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624639;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6yME9YubMZUVIqZzy4eDP2oP7bPapMr98LjcdNGTnHM=;
	b=c/43MXZUKb9qluODQz2hHDcZHG0Ac44Miff/woFQN2PKRimsLqxbJDC8ZJf5lt9mFTNI
	 ZTYe2emh/1St1imT56YdXC6hfTrlbgiBYjfWtUYY7sbc6ofcPV6h3QNiYAJNVCXItO9de
	 DCfq+JBU35zZ5JmhrMgiGd954w4pY1+R71MyhUXswu6RP81nSZdG/x4U9UGTVHqoPsWKm
	 E/qBPhAYtOMONFlkKCE36nFufmaeux4SWfKNw8nzVPKBYsEQulzXHm0TA672cWkXC7vtB
	 6+ANRaz/LmLM4RGxhC9oiK7CYJGqdfh99r7RdhS164lXO9svF7lUB7fI7tWl7CTO/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Oet9wtwG;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564B2606A68D;
	Wed, 30 Dec 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564B2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Oet9wtwG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6y
	ME9YubMZUVIqZzy4eDP2oP7bPapMr98LjcdNGTnHM=; b=Oet9wtwG/BKzP7yVw9
	1nyzk27O02mYOPz2+RY3x2Kbf6AGCA2/1hu7/CTVisgqR6V/lwFbYLCaABgxgNss
	+k7LAcFIEWBFgJcQHcqmM/aYPBP6ll6yw3J6URcISddWAUIQSEkG9lobDhTla/Rx
	KMEa6adsIQvM95zhNsleSiCN0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S7;
	Wed, 30 Dec 2026 17:56:52 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 5/14] md/raid10: fix wrong data offset for frozen reshape
Date: Wed, 30 Dec 2026 17:56:34 +0800
Message-Id: <20261230095643.801655-6-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230095643.801655-1-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr15ZF4xtw1xJF47JryrZwb_yoW5JF4Upa
	y8tFy5WrW8Cr98XFWqvw47Ka4rCw1DGrWYkasIk34DA3s8tFWftFW8C3yjka4qvrs8Zr12
	qayYgrW7ZF4q9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+QV2JWs01WV-mAAA3n

From: Li Youhong <liyouhong@kylinos.cn>

For a reshape that changes the data offset, the data of a block that is
already moved lives at new_data_offset, and the data of a block that is
not moved yet lives at data_offset.

raid10_find_phys() tells the two cases apart with
conf->reshape_progress, however choose_data_offset() checks
MD_RECOVERY_RESHAPE instead:

	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
	    test_bit(R10BIO_Previous, &r10_bio->state))
		return rdev->data_offset;

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress is still valid and normal IO can continue, then
IOs to the blocks that are already moved go to data_offset, which is
the old location, and the wrong data will be read or written.

Fix this problem by using new_data_offset unless the reshape is fully
finished. The reshape is fully finished only when both
conf->reshape_progress is MaxSector and MD_RECOVERY_RESHAPE is clear.

Checking reshape_progress covers the frozen case, because the flag is
already clear while the reshape is incomplete. Checking
MD_RECOVERY_RESHAPE covers the window after end_reshape(), and the
window on a clustered array where check_sb_changes() sets
reshape_progress to MaxSector before the other rdevs are reloaded. In
those windows the flag is still set, and new_data_offset is still the
location of the moved data.

Fixes: f8c9e74ff083 ("md/raid10: Introduce 'prev' geometry to support reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index ce768771e1bf..245f797abbf5 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1067,7 +1067,10 @@ static void unfreeze_array(struct r10conf *conf)
 static sector_t choose_data_offset(struct r10bio *r10_bio,
 				   struct md_rdev *rdev)
 {
-	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
+	struct r10conf *conf = rdev->mddev->private;
+
+	if ((!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) &&
+	     conf->reshape_progress == MaxSector) ||
 	    test_bit(R10BIO_Previous, &r10_bio->state))
 		return rdev->data_offset;
 	else


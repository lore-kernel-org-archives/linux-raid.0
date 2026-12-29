Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510685;
	b=sO8ABf2G6XlHIOG8SMA8p3uWbYucOfR3PmEhUgGmF89kADavEptVAw753N0T9LGlqfBA
	 4f1Aludmx8UW0HluATjv5uAeV+JHVieFLN9hz1M48PrrbfJJSnFX/OxbzrTDQX4rsAV6W
	 PhpO0MWAaFnMrY1urU79/yfkhxkfKK/NRDiVwOH+Tmnp5p6lA7L/9kORl3WcZGK1UOaHq
	 +GPYQ3Jmx0X4iabLmh4bI6QB8k95osi4qHo9NiqDD+3gGTurBQ2VcUAYc82QLIE3Pk6Iw
	 eAgQCM3M4eSWz9wDgmx5feA4Z3eeg0iEWUdYPy4BwllH0F7s3kpk/c+IYCrVUAgTVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lqOnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=;
	b=vfhNCpuRIitSWcmwnE4efqpy5Eld7SJOxIcJ1cN+lQVKelFsq0omcNT/avJuJ0f84LLZ
	 QHTi5mx9ISuRMGghTnz+hSxfflnFtIQJ3zBS6pwkt7rjPCKU75KztHMmRhUQ/Qm12cjas
	 taVAd1SXJs7kh9qNrlJthEJFfJFOD8oHvx0FoDIaT9oULuj9DeJioi5XPSloun6xwwIJZ
	 rxn7ZUDiT6Jgm4jHmb4gGIw89YH/E1dW6eiyas9ezwA7hzLYJms0Ud20yoFWzuEqtbpvF
	 nzfElITDEdXS8PnI+WNXIjScaBQ46TK/8iyXVSq52kqPjzGym0uY1uTOxsoUa9LwJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="UkOMnTt/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83602606A692;
	Tue, 29 Dec 2026 02:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83602606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UkOMnTt/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lq
	OnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=; b=UkOMnTt/098CJqVGEm
	EOX7OflH8AvRCHdpbDDxAT/x0BUGi9B6oqu+HYLjirQprS6NClY0bsr1CxNTIE3E
	X3yNVrPvryGV/MgfW9kb893XZCnbBNtTUkzAVyW10AZbtcdVKwV+DU7kykbek11/
	YPQMZ/JlSlj8YSjqQ8CYMg0f0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S3;
	Tue, 29 Dec 2026 10:17:41 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/14] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Tue, 29 Dec 2026 10:17:20 +0800
Message-Id: <20261229021733.3418651-2-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229021733.3418651-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw1xpF
	WIqFWYqr98A34UGwsFya9YvFyYva1UtrW3Kry3C3y3Xa1Fy34fKwsagayjg3sFkrsYyr1U
	JF1UZw4DA3Z7KFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMrW7UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3QW+bWszGEXg9gAA3Y

From: Li Youhong <liyouhong@kylinos.cn>

With serialize_policy enabled, rdevs_init_serial() allocates serial
resources for all the rdevs, and the normal write path of raid1 checks
MD_SERIALIZE_POLICY, then uses rdev->serial[] for serialization
directly.

However, writing "-writemostly" to a rdev will call
mddev_destroy_serial_pool() to free the serial resources of the rdev
unconditionally, even if serialize_policy is enabled. As a result,
rdev->serial is NULL while MD_SERIALIZE_POLICY is still set. For an
array with more than one device, the subsequent normal write to the
rdev passes the check in wait_for_serialization() and dereferences a
NULL pointer in check_and_add_serial().

Fix this problem by not freeing serial resources for "-writemostly" if
serialize_policy is enabled, the rdev still needs them for normal
writes.

Fixes: 3938f5fb82ae ("md: add serialize_policy sysfs node for raid1")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890fc1f4..93d1e08f069d 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3233,7 +3233,12 @@ state_store(struct md_rdev *rdev, const char *buf, size_t len)
 		need_update_sb = true;
 		err = 0;
 	} else if (cmd_match(buf, "-writemostly")) {
-		mddev_destroy_serial_pool(rdev->mddev, rdev);
+		/*
+		 * With serialize_policy enabled, the rdev still needs the
+		 * serial resources for normal writes, don't free them.
+		 */
+		if (!test_bit(MD_SERIALIZE_POLICY, &rdev->mddev->flags))
+			mddev_destroy_serial_pool(rdev->mddev, rdev);
 		clear_bit(WriteMostly, &rdev->flags);
 		need_update_sb = true;
 		err = 0;


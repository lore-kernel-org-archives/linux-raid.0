Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194032;
	b=njb+blFxO2I9wPVSs9NABVU6YQlLqvKpa2N07XlnJ3CpuDyzYNZSXPlW4xKkgtC72kiP
	 qZSjiuDF4Gt3vGPilPZAzg/kTQ7AKglDHAuWrT0I6umEEZIO2wg0O3+vMGwkdXBtqQSy8
	 u8cjSXIJyttJ4AlhlKFRQLrXU2I8amVNL/x9iecPKKDBDp5J8r+spi7YeDgztQxHW4qQa
	 wHjFE87i9gSD5r0rYNPRqjbe3qO+l5a14fkI+3x/TaSyuwAJaCMfsB92YFc3TpVSwMoiD
	 ZOr3FZyoBgAFRjGmtBy3khK3ggW7BqEhrIODW9dBK+tbALO8plXbveGAnFWSm3qgG/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194032;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0sTaWdBlWwdpcy+pqEiZ3zZNjffCCar0nq2+uxgO5rg=;
	b=Mt3KF9Xzaf9ECAFMngs2wdsXt6GlIM5JWOHlRK+5qfsFltpt99edOvKglTJIvlptlkyW
	 rnrmxDzQctRJfmTn3oej9Z3JQRLjx8WOurwAJdiespb0Jko8kvwd+Mijsl0680n5Hb4Hy
	 RYAZxQFfOxaQ6i+DSaBW75tkGTLqnUAvdOMnB7qzlRtg7qeF9InUVG/MmoOPpxde41RJW
	 fR5tmMxUbtm57hq3Qy+sw+1JN4UweAWACoK62OpUvPyfYXZARyMe9XJw5k5Enhm61hiZj
	 a9NSNI8PWLSl8f8Gm5zTSFDseWyP7XU8sme8jyeVEVOLrDsUMkFvWLBDX01rzhjp8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MIejiCBe;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92409606A31A;
	Fri, 25 Dec 2026 10:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92409606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MIejiCBe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0s
	TaWdBlWwdpcy+pqEiZ3zZNjffCCar0nq2+uxgO5rg=; b=MIejiCBedmm9YfZJze
	age8Up73XxMYesYPBtyWezGvSIQaCwg+eGBOPH9LHRvKBeZKFTvnzYmYg6emdEQX
	bhr/+Se5PUCPMfhwzI3tFKXm8nOmNQlSkrVQ+uGbmy4k2kIBkPJHmsGcjKSyXr+W
	Y0jHZFpIT7mYtFMTuOKLRxTe0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S3;
	Fri, 25 Dec 2026 18:20:07 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/14] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Fri, 25 Dec 2026 18:19:47 +0800
Message-Id: <20261225102000.793218-2-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225102000.793218-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw1xpF
	WIqFWYqr98A347Gw1qyayF9FyYva1jyr43Kry3C3y3X3WFy3saganag3yYq3ZrCrsYyr1U
	JF1UZw4DA3WvkFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMrW7UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hdM+msuQ1cxUAAA3P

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
index 03e35386a802..fab22eaa267b 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3149,7 +3149,12 @@ state_store(struct md_rdev *rdev, const char *buf, size_t len)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316501;
	b=sq4uQArP5Lpc5aXx8fRUmsPaVS2KIi8anLhwSylcuWL+OAqQKRCilttCWe+MfF+pjfUq
	 rgNaBuXKn6wRwaP1AXQs/aJkhF50kovb6AD1Ygp3zKg9sRGzjr259xONwQwRyezWpuyPs
	 OS8ezf8pLxpIbdT1flHKUT1si6zk+67gISel3tXIo3v7cIHadD6lsHPZAmeb71Nesmlgf
	 Ic5LHcROzb3np2a43nS8oegcdR8FdwDe0zvV7ZfD4qwhGP0wSyR68aHBY9rlHh9i5/82+
	 VE6psUni7k6UJavDyiVPPJrLZSCPgRQADUnhYGp2y49gP/96wT18zmpsdJZ44OPSZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316501;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uHztDwTKkk2Rg50Y62LP5mDcDZs9ryuKMSEFhXfOv5A=;
	b=h5APZ4IvHCUOy76XnUuX2pUic0bP9XCvluVfO05WSlZtuUIKbedJCFrkZodqb8azdafP
	 6fGjzommpNcrB3zVWS1fo9Vk6ckJlyl85a2oUuTALEXEKj3nc3+T8fdox/wO7tGAWk8C7
	 sWRIwGuro092muNrah1ZTH5yJkL24UfQFyyUv/quisqnbrGt9JzRxJj+oL1CoBnaIMZC7
	 hr+duwIAJdkzDjG5CYUlgVaz/Hc3rIqfVN37m/Ld7ap6uJEvfF7SvzSrYZc3El6KUySEG
	 T2yXQdx2DRrJS5ZwLysehFXXHKWEz5c9sowKPhLnOdTxaYjrqFvyjsVh9IjPdFAGHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=izgU5gTI;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pjFkPWO6;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A201D606A32D
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A201D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=izgU5gTI;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pjFkPWO6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316493;
	bh=qRT1PpDABia1IOu8nNRcxD8wAsvfqeIT7q12qVslSCQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=izgU5gTIu9AbODH4xnfRqxEkvorP/g7rYd2kdZEysuwGZUbeS2KJeU/2hvNOcUXNN
	 eaXrHNPCPFqZQhxVboK5RJ9vH1UYfsWP2AEEEu1Zn5Uuf+jJ3NWOIt1w7U1x8SdD+B
	 jQM7HptCgGl4thfqbjz+x2cyJRaczZ5XE1+N+AT+2GxaXB6822aLWNpDGwJrfyh+Ml
	 9g+ud6JTgdsxKBlDSpNQAhkboAbmIQJSywze97s0vTF/yWSGnsNU+QcaDurjGHRdVx
	 RxKFXY7Me1E7uXoIFtmDeZzruzyAfYJU0wNea4yFiKILzhK4ASDcuKiji9SvQ/6b38
	 Kxvswsja8pEOA==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id VEpzkr1fR2qSHCjkpzOqdA
  for <linux-raid@vger.kernel.org>;
  Thu, 03 Dec 2026 16:48:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316493; bh=qRT1PpDABia1IOu8nNRcxD8wAsvfqeIT7q12qVslSCQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pjFkPWO69F2BgOtKPYueJAzYq/ALyu3leGISyHc/SW9+Z8AlKAZShhaPikppSZB1u
	 haembLONQRG18xV/HPSZ9pAqVANOHLjHVGvEth75Sy5UeBNZLIOA/iKSXKdHu7G7Rk
	 VSmp1cOdiLLww9Eg1V45fKzJw/zuwDO6O9jAdaa+BP/Uv4VCLcssLB/uG9tod/4R4i
	 eNBtvrgDBJcz4rY0fynWLKBA0zcTfXIDXP8zL7LqKaY3L69J0hph+8pkOyW+UhnMl3
	 sunHNnZYAGB6II20/uePGXQTxa13JznS6Q4vPKu9gP8o8I1Adi2zrART0m+YJSHBI4
	 UF/jCPZ1xwQvQ==
X-Session-ID: Je-p5vpcTTe1J5acgFNE8A
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZY/KoMlFqJZ+HmZaxgd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id Je-p5vpcTTe1J5acgFNE8A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:48:12 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: validate v1 dev_number while loading superblock
Date: Fri,  4 Dec 2026 01:48:12 +0900
Message-ID: <179621082761.2397410.3913367575512805215@skku.edu>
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

super_1_load() copies dev_number to rdev->desc_nr without checking it
against the dev_roles array described by max_dev. Assembly normally catches
this later in super_1_validate(), but an array configured through sysfs can
reach super_1_sync() without that validation and index past dev_roles.

Normalize an invalid descriptor number when the superblock is loaded. The
normal rdev binding path will then assign a valid free descriptor number.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A crafted v1 component advertises dev_number 65536 with a much smaller
max_dev. Creating an array through the md sysfs interface binds that
component without calling super_1_validate(). Updating its state then
calls super_1_sync(), which writes through dev_roles[rdev->desc_nr].
Loop-device and md sysfs setup require root in the initial namespace.

The decoded trace is:

  BUG: KASAN: slab-out-of-bounds in super_1_sync
  Write of size 2
  super_1_sync (drivers/md/md.c:2353)
  md_update_sb (drivers/md/md.c:2522 drivers/md/md.c:2764
                drivers/md/md.c:2940)
  state_store (kernel/power/main.c:1052)
  rdev_attr_store (drivers/md/md.c:3782)
  kernfs_fop_write_iter (fs/kernfs/file.c:345)

The reproducer was tested on v7.4-rc5. The patch was also rebased onto
md commit c526b7cd32f7.

 drivers/md/md.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..172bc75fbff7 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1903,6 +1903,9 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 		return -EINVAL;
 
 	rdev->desc_nr = le32_to_cpu(sb->dev_number);
+	if (rdev->desc_nr < 0 ||
+	    rdev->desc_nr >= le32_to_cpu(sb->max_dev))
+		rdev->desc_nr = -1;
 
 	if (!rdev->bb_page) {
 		rdev->bb_page = alloc_page(GFP_KERNEL);
-- 
2.43.0


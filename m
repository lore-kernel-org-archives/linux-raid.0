Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322391;
	b=Xn1YHMLf/Ts4m/klGuw6m9YdlSblpHi+LyiEdUrOiTakXc9g/TAx75ItBStUY2cLYdN4
	 asO98NydZzyD9JXemI1XJPcdmScriI99Dbs5lmb7zlHWNMEsgN7+gadEvCgsLmoeavCi9
	 A6WYKHHSXh5AJUvHmkPOuvpRtK+b5KW2FCcseiHt+mhdrjsMBRRf5RVIgrYIMSJPEuuXZ
	 q3d0aYLpwbBbyO7F8Pm6a/9/L+MJHa07JAkSl/ub5DalmzrEVdTctcXKSaj1Whg6KzeeS
	 22Cnx5XeDYXlqIm+V6SNl4a2flnToK5qS1HsE4S5/PGLxEDjQqKa89qIvEOs5CPizow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
	b=didCf4Q6Aq1U32A6jQBOICBI+ub+b8ZtyFhpPt2G817vdKzWpkJxP6bVBmrzT0CaLoZ0
	 JcvaJwFJkOD+O+8LnVdIAPKMlEpe3vWDMu4Wc/AHoEg3qwfBeCxWtK5Z76pyBke9/0PnK
	 U6LIA7DXyCOgIIvJlsI5hIO4bYAWH74YS/MbJTFFXStlC18fl2/E4XWHnSXcI+/jlUb/2
	 mzOU9kjrBw2vI3q0adrC6w9e2DK69ZAgAXfswjG3YP3Y+g5FM9f7kOvLZygDhAvWeR/7U
	 TcJHtjy4MuQYzCRvcjA7e3seQqcUhyj3Tg3+O16Vv04KFsJNDMN3492G9UHJvtSENXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lvzKge;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A226B606A32C
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A226B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+lvzKge
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so109723c88.0
        for <linux-raid@vger.kernel.org>; Thu, 03 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322390; x=1796927190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
        b=e+lvzKgeVSJHVzhsvfkiLP0iDTXzuhtvDmbC8QyNwSpnoak+EUt5CmWw2slfa/SrSE
         erha1372QUdlGiVjFphadx2EoMAHvTT91s2xEmirtJiKB3DhM6MdnnqxHNks3McogJc3
         QgMyYGNq/ckGBuYHxvi42xMMQo/gqD7yKozvg3NEUfGNMBfb5Y3PBsAedKqtsJnbpAap
         nCkOY9y6EuChcNyo7gGJA+A7dmHGF3i0qocR8U5AN8BeAGT9ess1wPcQejsoIP1tt0jA
         E/PyCBITjaWLOpf4L7TiZhOZS9e8ZcxlbNBEaOY2MpGExWI8KawQQPOMX1JSvjkq/6I+
         +9SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322390; x=1796927190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pISav37pf+nfX/cDMWGXf4O4dJFUlutXFZOuH9yqwqU=;
        b=B6hyKcSLBZn7zrvjL9RNFTHrs2Ry2pDcFy8n8tovWIdnoECy6lEdZWi26is+s/T9rl
         1cSPFmMvKZNWVnSZkgowdbdncvvcMxFwGMs9Zyao7Id6QR2j2yTCwlhFmhEvmkdyPGrx
         uQ9v/MvJicgDoh9IG7u3HuxbX3T36bNvczTEIYpzvMo1MVF16ygQuPaqiyX8JcEObGVB
         MqeTq9al8qXGiJ780/RKE3gwHALijhrTGG/XsSsZHPkUkGzMXANnl/SzjsHPPkQTOIu0
         LPChE3r/OpXTSIxsid229AAnpE2Q4vFfJxlAyLo0HIVP8pAuk286beiVn1Fw3wQ0AB7f
         XQpQ==
X-Forwarded-Encrypted: i=1; AL+hErGaYZK0BKxCsmJa9r6/WUkzgWW5ZM1grzAxJ8MyR1Yq7hHcTdsvQ5PnWBlDQMcbW9MUFW05GF/pVcz+@vger.kernel.org
X-Gm-Message-State: APuU4Z+SnamkTXhUXci1NvRDuDtNha/ZmsfQUCxQ2uLq24SK2yYvcMPb
	LHh7aHLRiJO2qzzqXiLwbisQAHQosXUFbS9Z9tc6ExPOUOSPrc0cTUkCUbd+G3fF
X-Gm-Gg: AZFdTZeG/VmgUtWFNeu4FLEBqBz+zVKLDTRhDJP/FHrrZzjD+QnMxCYJqvEqQ50iPAw
	f7dT7O/x8rnVZGklMw8tKuhf7UQZ08v4ufHKeFn2E738NqYuSIA9OB20eGIF2jZG/lO78fTWfVS
	v/IfIwO9KWzndMHpyi8QgO8647i9/5CdPH/zTJ3HCt6oF5oUJ8r1rfB18wLcxuFHqA/QYihqMQm
	EOtAPP+HcL1Yv/9awTZCk8oVLHPJ/sK/o2lUvIUGVPVca4YJer+X9NU0SXYi2YpXTlhoT7bDYjB
	F0lrLF/Qwch3H2uFIeuQkf7dhm66a4GX0xCLsukzBDx3YgLwBnF7jJEds+aL2ROCzCpkZ+eMMZ/
	M3AhzzRirx9OAHkNY6whc61ZI0pvcZ0lTHDdoadkS6cR52oty8uqN3yLsmefRznZPSN7kOkp5l4
	g9J8a581EaXjraaAA1WRE7prr+A7+sOYnH5riTbJri6Ljsj2ahPNL7gceCOHppGrH/bVGoDUR0e
	ZGszW1IrOXihigYXnS12vinPh2wZIl9vGqV6u+kZMCZ1ydUm0ZjAhNsIprE4AILvq3vgPAxv4uL
	sIU2nmz0tfoMMgFLn7g28xdCUZHVrb2FNThHpHGosAOoPCprx3Qh7nkCjAChJcTd23Y=
X-Received: by 2002:a05:701b:4281:20b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b55686523bmr43885460c88.7.1796322389645;
        Thu, 03 Dec 2026 10:26:29 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm101211691c88.3.2026.12.03.10.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:26:29 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: reject inconsistent reshape state during assembly
Date: Fri,  4 Dec 2026 03:26:25 +0900
Message-ID: <179631974158.3729010.8619704387637000613@gmail.com>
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

slot_store() permits a slot below raid_disks + delta_disks while a
reshape prepares additional slots. The v0.90 and v1.x validators can
copy a nonzero delta_disks from a superblock whose reshape_position is
MaxSector. The stale delta lets slot_store() pass an out-of-range slot
to a personality whose table was allocated for raid_disks only.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in raid10_add_disk (drivers/md/raid10.c:2106)
  Call Trace:
   raid10_add_disk (drivers/md/raid10.c:2106)
   slot_store (drivers/md/md.c:3370)
   rdev_attr_store (drivers/md/md.c:3788)

Reject the array in analyze_sbs() when no reshape is in progress but
any reshape geometry differs. This catches both metadata formats in
their common assembly path, before a personality allocates its runtime
geometry.

Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a spare.")
Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

---
The bug was found with an LLM-guided test generator. The original report is at https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/. A reproducer is available on request.
---
 drivers/md/md.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..1cf2cfdd8643 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3943,6 +3943,14 @@ static int analyze_sbs(struct mddev *mddev)
 
 	super_types[mddev->major_version].
 		validate_super(mddev, NULL/*freshest*/, freshest);
+	if (mddev->reshape_position == MaxSector &&
+	    (mddev->level != mddev->new_level ||
+	     mddev->layout != mddev->new_layout ||
+	     mddev->chunk_sectors != mddev->new_chunk_sectors ||
+	     mddev->delta_disks != 0)) {
+		pr_warn("md: %s: inconsistent reshape state\n", mdname(mddev));
+		return -EINVAL;
+	}
 
 	rdev_for_each_safe(rdev, tmp, mddev) {
 		if (mddev->max_disks &&

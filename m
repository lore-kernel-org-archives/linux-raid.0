Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077721;
	b=YQTj0C9SQpAvhu1+zeaze2ixzl/NSpLWsN9RS6u+TIHQaIj/yA9I/r3WwPtTRzE3Rfuv
	 PNjZ6C/kfY0gBplYCyqFGwkrs/YkEspWTkuPejsILzHbZju8U0JCmnUftl4+ZLhgHQpRa
	 rzf8F33xW8OIMoDbPP8Wp2jRaDrZfIFeO/lmCNU9TKXu1ANU50QkRis/bVZ7JUXw+8zzd
	 jY9/0nS8jhCXUCm9iVjCN1XPxvaK+SjgjH48+mvd/dZorKwsaouXL9HyumOS7esGUHalN
	 aKn0fdjbVuGd6rGtML2lHUuTxYmt6UDSQyF9wyNOWyefzjlOSBIOUrqTm5wR2qZzpwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
	b=QkqoGazok+bI10qBCaRLWg271E3grJPgMLpzOQbXCgO2ht8ErYj30YcVDRJF/3w79a96
	 fvLIWbpto2c2Dp8Osmb4Srn1JpR0326S308eJZxecMbpzhhL6lAg7N0sBpLX4ieLQlm6E
	 NaH28Hk77//AwsM0Ov+OIkWi5Jik3iI8ezCwKUVEUEDGPBfTRfg/rN52vFLiDJIeLCSJj
	 ZysQsqm4zpp4K/eUnH56ILeaiPDT/erTEPo2zjhC6rwUkXYHEiDXBxb1xH6qHMqiI/ALi
	 8BdC+RE8N/uhCzTyekBvlxS1uUmZeLR478xrcKu045bg8DzGflfongkTvJ5L3waJrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1HgTqIJ;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952C0606A31D
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 12:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1HgTqIJ
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so672732b3a.0
        for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 04:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077721; x=1797682521; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=p1HgTqIJ6RtS2hk3+7AzGiPyQoz3u7hGZhZm+KBLTLOe/qvWMc9M+b3weKFn01pvIW
         d1WyQTXrnAGZPkRwO+SKo2s1lPhC9X8T1wWxKuvVAlcoPAnLMZ1A8boeC4fgeoqNPDB1
         yKdnFckDa8k58SpLU+cIMzBbfVEflp04WXeQbAofU51RdYtGjZbC+ItJTNSZdF1fdwNy
         l3Qppt9imFGFul8JqXU+WF82h2zEcbV1+qjc3VpkhdngpTJ/4nCj3YoNVqd4fwsMONx8
         XoxUJZqdDz6ia6b8yD1VVh6Dz7AEK8dzN8g9uciIWJr07ZboC6XCsnf/coQE085tDp+r
         299Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077721; x=1797682521;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F1OXCpk8YBWreGE+7xJ/abLEHtjrexEslqJ1mbT/rkw=;
        b=jEhYBZnwmzPfM/kSMlf7c+BgnurxYGm8wbIESnQ5Jmo3iFgCZIeo0pdMZjsYrEfOG1
         ArTXxOth4GkFYgfS7awjmJ53sRvU7k2Rr+DDcfkjSvbQ70IPK9as/mEskwcCusP9J48e
         SQVApDouT/Z/LjFNw6MdNB1aTb3r+rNI2sy8Bzhldpe9poE/prShZIpUHlOoALI10+mn
         FR3EVZL++dWIMafSA7jMv0yCMt/m2fM0lAkTToJu70fjl/ZLwCD0FcQaNhqoalsSIoWf
         1jRRhB3y5+PBeSVkRDmbGMViNYgvCL/UjK6RRDRRrvonYwT5810iXm4AHM9PExkpLuV/
         m1UA==
X-Gm-Message-State: AB4q+uEpHy3FAglBHgcmUncjNlZIyfyAPFb/IzBAewE5Z+0PCf1iNUeI
	kctaE0xBfXZ+HvP7m6HYW1PduAQa2axr+9BYaHA9/chq8wERAPS4cDBI
X-Gm-Gg: AZFdTZfonx5VW7cXOd6ykLAPkZma3jSSc3osLyvr0wsuQMBVbY5ld+FQts5sRtIleSA
	Ws9XTOqBUTcYIQ8G2odgq6OkFgo1bMYS7+1pBb/om7y3c/C+xdumHzpyYliLPhX9j5+1szTlNDZ
	k0gssP5CQW3Qxm69OM56REYDoRnRe6yfdnm4pYJeamow0RkhDQo1kPREZh0m5ACDOiehQ6PjVr6
	yjsT78ksza1rpOQvN1fqKF/3Wa0r49fsK1KB4CcHKiEpYD7w+UEDAvgNTrh6YaOCHCJuPLgfaSe
	6+DF+nTux/FGvI/qjBEePufH4KHKeyt+fzwXwcFvbSJLBztbRwA7cxb5P3QwbZl/tSJIbVeTjjJ
	YTSvwhU21SWZEUQ6HqrNUCBtiKwsA7A2RuZ64JSox/Nd+amw34Pd43S3yijv/jw1lPXQsllGvhF
	JF8ujPCgGCJl0o1A3Bf6AJsUWfiG1zC5d0LiXp/XAOFI07ixMWKoYzqlWtwrVXGQupNonc1Rwzr
	R49L8fJvrwKMs33iGTuo4XuuBRwK7RZjsqC92JxaHM/mwr2ZJVkuF4hxWu+g3KzfkDChSy4oLV1
	WzSsIyltKRvNrMg5qZKDzjlB/wwd9iwwZEm445yKCRZ2em/96ooscjy5vO+IQNjNOm8CXkQ71Xm
	BdG8ixDHVgaOBguKIqRHrOOzFCpcmwrdbAFTcR2qgzNsYbcor5FuFBjTboB3K/gCoGbArNcbmF/
	pHHsezkDT8rIKSgBmqSKgI018ENncFjTDi/+JX3gGbrk0kTWReNhGEJIilWUk0YGxS5JLZD1rB1
	2CZirhzPmsvbs76fWy1Zi6xpaxf
X-Received: by 2002:a17:90b:254b:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b8e06bf333mr1104410a91.37.1797077720840;
        Sat, 12 Dec 2026 04:15:20 -0800 (PST)
Received: from ip-10-0-133-147.us-west-2.compute.internal (ec2-3-42-157-143.us-west-2.compute.amazonaws.com. [3.42.157.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm5127376a91.4.2026.12.12.04.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:15:20 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH 6.12.y] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 12:15:19 +0000
Message-ID: <179707771984.2388.17329123971175292872@gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.

A user with CAP_SYS_ADMIN can set raid_disks to a large value through
SET_ARRAY_INFO and then start the array.  The size passed to kzalloc()
becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *), which can
require an allocation order above MAX_PAGE_ORDER.  __alloc_pages_noprof()
then warns and returns NULL, and kernels built with panic_on_warn=3D1 panic.

Move the existing device count validation before the allocations so that
such configurations are rejected with -EINVAL.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..8f09596 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -75,7 +75,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
r0conf **private_conf)
 	*private_conf =3D ERR_PTR(-ENOMEM);
 	if (!conf)
 		return -ENOMEM;
+
+	cnt =3D 0;
 	rdev_for_each(rdev1, mddev) {
+		cnt++;
 		pr_debug("md/raid0:%s: looking at %pg\n",
 			 mdname(mddev),
 			 rdev1->bdev);
@@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);

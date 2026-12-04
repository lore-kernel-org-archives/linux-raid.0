Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349536;
	b=jN2aK7BGZPlYfxXKSYE4eK2qZkvcIO/vbL+NlxWsh+YB29+B5idcb/cxrl/BCoFvrdVz
	 Xrm1lZLJ7UhyDIcOdw2a1AFUYxDsX8VV4hy+WvStP6Xt6mn0w/BZ98qHTMiUUdy0xw+Hq
	 WZJTQsZKFjqbz8UVlYLJxKV8fWDNsUqMWkXqm3CsKNYzkelf5vU6zVVzRKfMy7Phrsr1Y
	 FnVx/59C/JXs/G4LNGNKL8Vr6KeVCZQgwAeCpXvWWta2HXngSHXVnOibts/30UShK2bK+
	 xFHI6j0cj+7tN5txv6sW1i5xCo2e3fbcjQml/3+oLUXRgmuyue3FTb56Mo59NS7UpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349536;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dfn0irGp3pYN+6DkW25vQTOCGp6D8JwgNrUwqf0Ye9A=;
	b=3fRW+J+xNy2pHYMXTT/jR6QX0rfsZb9czYYnnrY750O3EBvxgBjRMwfAcu5pvo05qvsS
	 CGmia9PdUrPvYM+mSgJOP0OYBueto+dVTyX359+IdQEvdd144AIpNIuw9WN1KLdBUKyqo
	 iMm4CanTguOoRsKre7mG4F6RCbIp5lul2smSY2EX5/Wezrye4yK0pCxV3gmpjZ6HaV7Pz
	 bxNyGi0KShMaC1gABLaJAxo+3MdF+EUNOhKHUwOifOkAO05JKfPYAG8nGMVyovMqndbSh
	 VuyzJQWft04pcd9ia0SmUoZxljm4vhYxKKpsKwLvLGbM6WLRHXQykzzbsFy6/hQ6Nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=CHuMeWWJ;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7046E606A32C
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 01:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7046E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=CHuMeWWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796349533; x=1796608733;
	bh=dfn0irGp3pYN+6DkW25vQTOCGp6D8JwgNrUwqf0Ye9A=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=CHuMeWWJAx+MyVW5gps5uTQoKXtImo3Ras9Qwf41XqLgrD7OjGubGxlRgSYy62shH
	 OLrFGbNrZj0+asDGnTRO7mDzNmHI/5auNGkm9BL/3Tux8YR8CPD8ru5c/xFq+wuodc
	 0LpTI1o5R92if1g/NoObp9/t+bsHO8IjFQHFAZratiJQ8XSRGcS4qoMbxLKnEJU+Na
	 qJU6E5+kaVnQ7XUJu03FjS7Gy9hxT/zsi9iFKoPY8R90OM66qxZdvMFsW+E5wN6/9W
	 w4eYT7zRnhlSoNCEl7LaVExI9Z2IrzyIEKpg8PRZdCQzz7w2M4lE0YRRA3nUjn8S3B
	 SHSOc1Pg+xxdQ==
X-Pm-Submission-Id: 4jgZRD6Ddqz2ScdF
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: suspend the array before slot_store() removes a device
Date: Fri,  4 Dec 2026 01:58:35 +0000
Message-ID: <20261204015835.1258975-1-mc@raidlab.org>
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

Writing "none" to a member's slot removes the device without suspending
the array. raid1 and raid10 rely on suspend to keep a device in its
slot while a write uses it. A write that read the device before the
removal takes its reference after it. The write then dereferences the
cleared slot, which is NULL.

Suspend the array for "none", as rdev_attr_store() already does when
"remove" is written to the state.

Fixes: c891f1fd90e6 ("md: remove flag RemoveSynchronized")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261127003231.1180197-1-mc@raidlab.org?part=7
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
The new check uses strncmp() like slot_store(), so the array is
suspended for every input that removes the device. Would you prefer
cmd_match() in both places instead or is this ok?

Reproduced on md-7.5 with a test-only delay before the write takes the
reference: KASAN NULL pointer dereference without this patch.

Prepared with help from an LLM.

 drivers/md/md.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..667e3b5d1ba3 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3779,6 +3779,12 @@ rdev_attr_store(struct kobject *kobj, struct attribute *attr,
 		    cmd_match(page, "-writemostly"))
 			suspend = true;
 	}
+	/*
+	 * slot_store() removes the device for "none". Removing needs the array
+	 * suspended, like the state_store() commands above.
+	 */
+	if (entry->store == slot_store && !strncmp(page, "none", 4))
+		suspend = true;
 
 	rv = suspend ? mddev_suspend_and_lock(mddev) : mddev_lock(mddev);
 	if (!rv) {

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0


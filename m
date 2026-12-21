Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.226.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843199;
	b=bVwAksIXR226+nsXLMJdZEgPZvqu8wESfXkEMah5vtEfFTP0xj03ugKrSHFYZ/i9ZNCo
	 mXEXPEtoiwXH10ZvahJDMKGNidv//q2Nb7mPAT+IF/6tyw+P1aLLxlQboEW3DX+MulUzG
	 PdwnqEp1tZwE1M7pJ8a+1pOq/jDQM57Ay+BIWEFDnhPtfBfkb3qtUmQE+7M5RG8KhKkKW
	 BC2y8lNWlPg0y9/GSp2YWZtofgznU8NNY5yXkK9es6cUnGGcAIme6M/8Bq5u6Ptl1yUSL
	 I9/3DZesQ2Kf5iVW6lmaCC1jJeVa9aylJNDM1KpJ99qpFR9V1tIZA7cIRlZ2ODK1KVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843199;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=LanF7MYzjQ/UxR8qlm4o6JsJIY5Rqm1Yym0br06MRis=;
	b=OY3YWjsJ6+3t6KZ8Ks4N9ME00JOIbz5nSqxTgiSFVXNsE8bQq1/lRErdmqDjqr5GIP+x
	 qHTiV7BJ5+AI+PurinshGoCDhztXBIm6F7IcCi+mRTUq1Ka+gLV6I+QkvgF9/0AcPys9N
	 y4NcKWqYlvXl2yCJ9XLcgRokHosfU9H6oDEAhxR4F3l+91efeHAhuia2YYzQPBu86B1tc
	 zJ9ZKZc80vHyBi6T/4SJHtK+4wMDFMC+x+oT0vLk853df/Vb3kwDEKq8DIJ9RLPbNrfvq
	 e2PLVOJqa6aBOtMjL3gSeGE3m5N/rmm30jZLjvI765fQzxm9npEB9Pep5W7FDeZ4a2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WYITPc8B;
	arc=none smtp.remote-ip=106.153.226.39
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [106.153.226.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7974606A336
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7974606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WYITPc8B
Received: from sakura.ysato.name by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261221085311378.BREM.17441.sakura.ysato.name@nifty.com>;
          Mon, 21 Dec 2026 17:53:11 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id EDE781C0497;
	Mon, 21 Dec 2026 17:53:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [RFC PATCH v2 4/4] Documentation: md: document the external bitmap device
Date: Mon, 21 Dec 2026 17:53:04 +0900
Message-ID: <20261221085306.106606-5-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221085306.106606-1-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1797843191;
 bh=LanF7MYzjQ/UxR8qlm4o6JsJIY5Rqm1Yym0br06MRis=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=WYITPc8BaYqnAxUH5EfxbjfsTarf3Nc9QMnlod5kymkIZQIPjTPwwuqAq39k2vfS8G6iCe8l
 Z9QCuG94+CHxG3arFMOcBp/AAk8d7MJw8RiPs0KKG1fgxPfUnLlEx2dCAuS5O2ZDcDx+Y8TWwv
 ApserCS6Xw2OlvuZhBGB1P8IffhEw/cqppEZuqSbxQI2w9lkDeSP7WJ8IuixOFakUoapZgK8HJ
 4/zOgj43UnMfD3DNjpW7f+U2fyvLKEje74lKUOdptDU3CWdDvkfTm7GcLwSIlRyM+A/iFch+9G
 Owryzuq+SvmZltjxlrl3egsuDJFKh3ga7/aWzVhecJIyoulA==

Document md/bitmap_dev and the "dev:MAJ:MIN" location of the bitmap, and
note that for an array without persistent metadata pairing the bitmap
device with the array is up to user space.

Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 Documentation/admin-guide/md.rst | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/md.rst b/Documentation/admin-guide/md.rst
index 003fd34f73bc..4125f49320db 100644
--- a/Documentation/admin-guide/md.rst
+++ b/Documentation/admin-guide/md.rst
@@ -400,6 +400,16 @@ All md devices contain:
      llbitmap
          The lockless internal bitmap
 
+   bitmap_dev
+     [WO] Attach a bitmap device to an array that is not yet running,
+     in the form ``MAJ:MIN``.  ``bitmap/location`` does not exist until
+     a bitmap has been created, so this is the only way to configure a
+     bitmap device before the array is started.  Writing fails with
+     ``-EBUSY`` if the array is running or a bitmap is already
+     configured.  The bitmap is created and loaded from the device when
+     the array is started, and the array fails to start if the bitmap
+     superblock is invalid.  See ``dev:MAJ:MIN`` in ``bitmap/location``.
+
 If bitmap_type is not none, then additional bitmap attributes bitmap/xxx or
 llbitmap/xxx will be created after md device KOBJ_CHANGE event.
 
@@ -409,7 +419,7 @@ If bitmap_type is bitmap, then the md device will also contain:
      This indicates where the write-intent bitmap for the array is
      stored.
 
-     It can be one of ``none``, ``file`` or ``[+-]N``.
+     It can be one of ``none``, ``file``, ``dev:MAJ:MIN`` or ``[+-]N``.
      ``file`` may later be extended to ``file:/file/name``
      ``[+-]N`` means that many sectors from the start of the metadata.
 
@@ -417,6 +427,20 @@ If bitmap_type is bitmap, then the md device will also contain:
      managed metadata, the offset is from the beginning of the
      device.
 
+     ``dev:MAJ:MIN`` means that the bitmap is stored on a separate
+     block device.  The bitmap superblock is located at the start of
+     that device (sector 0), followed by the bitmap bits.  Any existing
+     partition table or filesystem on the device is overwritten when
+     the bitmap is initialised, so use a dedicated device or partition.
+
+     When the array has no persistent metadata (for example one created
+     with ``mdadm --build``), the UUID and event counters in the
+     bitmap superblock cannot be checked against the array, so user
+     space is responsible for pairing the bitmap device with the
+     correct array and members.  If such an array is started degraded,
+     dirty bits are preserved so that a missing device can later be
+     re-added and resynced using the bitmap.
+
   bitmap/chunksize
      The size, in bytes, of the chunk which will be represented by a
      single bit.  For RAID456, it is a portion of an individual
-- 
2.47.3


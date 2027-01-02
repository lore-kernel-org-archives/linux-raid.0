Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882565;
	b=G8xFyrjFkJnbB4dJQh4h1ggl2Gdzpk4rLeg1dYXNDTeo6VBtUnD+wpWSKtgTe/KD/e2y
	 ACVkCvmpGndj5Z8tMGX4tFirCTldjR02OgwuEO5UWZ/GMugZM14bVidGgwDpuASPaqioS
	 LOfDkEyKyh7N4IC04ZLKqpEk+1kF5uaGMMf3GSqpHFJOkJA1QqlNRo224A95Ent6cCk2y
	 j0Kaul4MEzv77uHhvP/vhuaHoIEpgVOW1zZNAlh6bohUs60a/KGlJKq2BKWlWMBPABsn9
	 HjQew7AQHTgAbbx3pTcSGmWnNxxapNSPVmQGV5QaTf2sM267nhVJ3vxpuGcqgiv8sVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
	b=4AcExFgWEE4rtlpwzSDY5ADfDce4h9a8WOueKt35yhP9bEqe6OdywXl0y3bCRYgXzZpL
	 ZmSzAxlP6IV7E8sG7h5MisMv52mT6Y51Ni3s2fQ8e9eymBeNiPBitH5oIQ2KiFhdejQ5t
	 YYFwzAXvd8MhiTRr102E1Eu5uAmHdVl6JhEXV305HCRi80d8m+sXghtCmLSUM/ZQi2YQ9
	 OcLEbC0syzEF+i7cEI42/DPCSlDDSwWoVqFKgbPrLN5Qaz/jVQSKAisv4Cg+Ko1MS2F5M
	 FBs1NzDd2PFksy3trVty8qXDhjaRKV5wYGJ0Jg4i4Oe79QmU0ODgJRsZv5+4Cw0AOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xcqDlOE/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4831A606A687
	for <linux-raid@vger.kernel.org>; Sat,  2 Jan 2027 09:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4831A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcqDlOE/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21707671eec.0
        for <linux-raid@vger.kernel.org>; Sat, 02 Jan 2027 01:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882564; x=1799487364; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
        b=xcqDlOE/gv3FLzfLK2BH0cYi0SKYdn7raanrHJlTUr/57CLJ+gHCRBVYHRQsdDSbWB
         rnZQHqcI+6XN90ePerC4avpphT2xxK2Pb9wmvtFFKZ2x28EOhOzXOZROczjtGJawwgHg
         9DjoE5GtH3jRk2+gHFTxCV0/xnXuYupRSSfdn8doDVku1772UhmWzuPNI1ZQJklthMNr
         u3AqMWk117HJqRFT07RaUWl82raYXDW9sd8bQvFcTD6skSt+s9j/dBwO8IFVS1/wTC1z
         jXxZ16jBqxknrFEKOzNeqcqHnNXvcnN0gtnTrtfFuqhnpXT27nfhfNGguhNQkd9XLaHP
         W/ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882564; x=1799487364;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DwIaKdvvLgZE3L7uja4/JQ5KTDYM0kHwkeLRQCT8KB4=;
        b=25/pC70fv6e3T5jsBiWdRqRtVs6W0i5qDYvOGNYx+fh8excj1gp4XsNA12/bMLJApu
         bvyVAt0dw8PfFip+Xvq8CZB59hrzqwmmTdg+8NyAZk1tYOr4RqyqilKEkdzxVBq6eQ2g
         RKv0B5Xko4r0nuMLQmivgAta5whzs5t7wXtrPR/RaN7q8yFbS41NADxxSDblsSIfi8YM
         sY6Un2ZdXbvpyNFbC6Rwuv5LBIlptZfmse/eC5e8d1BBeehCsc1Z9MsX+Qa6vDSf+SBC
         194P2i3oeEgzQ8m7BoE5Rf/C9/DxXu98/0W904ntmfshN0Q4ozFkXXhJzJIsIUp/sM5D
         Brng==
X-Forwarded-Encrypted: i=1; AL+hErGiuSiNYpkvg9gPZblLZ8FRXxuT/cccfkUEflvH4HQMkrYVD0IqkKIEM0deSq4mE9o1DJ0rch3EdNj8@vger.kernel.org
X-Gm-Message-State: AB4q+uHSWCwJEbP8i6CJpjHwFgOH7JWt4un1Q+n4Ktc/BvbDH5PjMY4e
	9P8U9pdF48eufF2ouR/+yutHlmpX+Jivl9xwLTlOVmEianD4pGTwVgoF
X-Gm-Gg: AZFdTZeEbAt34ISI+lbJhPKQw1wbm3FGrfBvtvY2hTgOcR7h/nRKobNnhTZVozOYiV0
	HJihEPktwUgfmIseR6BWxL0sBTm71WMFwz63lwg6d/+0cd+oHGod9Z7MLwkHzcRmoztZqpXphLm
	omUiyJtL3VnX77iu69pS+BFjiFzABBpRfrMQjHTvA3hI13uwCRemJHEOMm+8qPZrR2U8Vn4lLmk
	fui2lBsrl56ln2HkEh+tEOmmGCRlyxctrA4EfSdZ3GJhf0cx6LUmXJE15qr2om/+RhzJ80TW8iR
	AxBN5ED3wsV4VIV0U0vlGcyCtlEdyAtO6EON6F2jx73IF4dHBHVMgd5VEvIwcjr3JbF79vtUyAI
	KpA5sDlgGpjz65PXAsnetqOqOwcC/eoj5vmyN8dpfW3JQm/HE/chBVfMXmCDNPh32e5DJp1OWXS
	opa6hBeFhwYrW78bE+bFHbYHE5cEdOrg2JOOhgsKBAV3Jf50QnunCHVs1Gyb+aAAruoPjdxcna/
	FEf02P5pz++0wZGPrXLqTZj6P9PFbrOKxN0TNg/B7VcCDUX7O0SbbN0J+AOi5DeBZUn2c4SLx3V
	QfN0epZ8OjTKzFpZxrdU8eath7m+1h8zKcsFa5ZFU82Xh0EuQIthKrgM+Bo=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr47602978eec.18.1798882564158;
        Sat, 02 Jan 2027 01:36:04 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm122932105c88.1.2027.01.02.01.36.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:36:03 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v2] md/raid1: return early in raid1_reshape() when delta_disks is zero
Date: Sat, 02 Jan 2027 09:35:51 -0000
Message-ID: <179888255117.40900.17257922081288352083@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

layout_store() and chunk_size_store() invoke mddev->pers->check_reshape()
without suspending the array or skipping unchanged values, unlike
raid_disks_store() and update_array_info().  In raid1_reshape(),
attempts to change chunk_size, layout, or level are rejected with
-EINVAL, but writing the existing value passes that check with
mddev->delta_disks == 0 and still runs the full reshape.

Because get_unqueued_pending() subtracts conf->nr_queued[] from
conf->nr_pending[], freeze_array(conf, 0) can return while raid1d() is
still processing queued sync or error r1bios from retry_list or
bio_end_io_list.  Freeing conf->mirrors and replacing r1bio_pool during
such a no-op reshape triggers a slab-use-after-free in raid1d().

Return 0 early in raid1_reshape() when mddev->delta_disks is zero,
since there is no mirror array resize to perform.  Actual disk-count
reshapes continue through update_raid_disks() with delta_disks != 0.

Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Return 0 early in raid1_reshape() when mddev->delta_disks is zero
  instead of checking MD_RECOVERY_RUNNING / MD_RESYNCING_REMOTE,
  closing both the non-sync error r1bio UAF path and the md-cluster
  recv_daemon() TOCTOU race pointed out by Sashiko AI review.
- Remove the inaccurate reference to raid10_check_reshape() from the
  commit message.

AI assistance: Antigravity/Gemini assisted with reviewing the v1
Sashiko feedback, refining the v2 fix and changelog, and verifying
the patch before and after the change in QEMU x86_64 with the syzbot
C reproducer.

 drivers/md/raid1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c..20adf96ae 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3313,6 +3313,9 @@ static int raid1_reshape(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (!mddev->delta_disks)
+		return 0;
+
 	if (!mddev_is_clustered(mddev))
 		md_allow_write(mddev);
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3


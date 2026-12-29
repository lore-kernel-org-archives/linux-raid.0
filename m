Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512460;
	b=K4oU4Ge3ypacJTJWujnuLwalYCMjLPoLYei4VrMzxIajX3JONv09zWAPULVfi3BUXrvh
	 p+0Rq4AJDj6m/qbxxUl0uK+67YKIG7CFX675VnlNGoeqJhCQGaWj0vqr+JvTE/dM5IiB5
	 t2eBDBvZBbsEgHLD4nKhWnGYVmWsowh5xQ/aUHaP8wMieHhI1BDKVzdOqKcc6kqIjrgcT
	 SR1I5KuVATlbf2a0dAMKwNefwC8pnDesCfG04eH1ymGBZEm83mvDiF2ni7FYJIeYYz+kQ
	 vz57hIm/EYRz89DDZvcArwJoysnlmnh+0Awdh177s+NrYnPTq52PBa+g7wJ3Mb4U+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vjzIpsQkSYq6l/6xWNeHPwCMWmxNs65cF/pqqiGHy1Q=;
	b=t5xheVza1LoP8+2UXdcbCHKNoM9y8xE4vFYZ3GMYxiuVCGK0a+JZusK0F8Y6O88FD+TK
	 qf9Lq9HY4Mbc6Zhws2AoP8SzOGl7VuQWKbadee1kIcBGG6yq2f0xK1SEd+PxGSUEjW8B4
	 boSgn8krXhgfW7c0NjDYOpgF7BGNg750FK0WtrihqupdnEFYELdoBtqeG2uMe4MVPcMQv
	 chpM9Lbf+5ijXPMUcJIkljsbLBl7vBihIx5Swt+DobFKKxWS63JBX5ntyRJKGZVUZ6qsf
	 QTJR816YK//rhN25mW7n5XB0WZ2xoVyLIv2GObv7jf/ELl1NtY69EnJy5v/lXlxSD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/AD0XiQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A4F606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/AD0XiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9DE1F000D9;
	Tue, 29 Dec 2026 02:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512460;
	bh=vjzIpsQkSYq6l/6xWNeHPwCMWmxNs65cF/pqqiGHy1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/AD0XiQ3gPVeQEi+2UxSFlWebpNCzwiuDmomlXEeX5i58j7tZ1XSO62FsOt6RwSr
	 vuBtcXrbYzx4sbc0XBLxjPXRAYIRDVpn2Fr1V5YQUo6R4YZnbAHMZD/N/9egqtGEM/
	 ex6wBrNvh0oIsxXdysFKX4/9hU/LDXuXZHPzPtJBosubI23f0r1PRfNxckFW3o3Ntx
	 YVZOTEzasx4vrQiWFRLss6cbxeTPwNUYa8xlpeCX033TrCjLw05ITtRNlSSLHo4dDD
	 rJGydaCMIYLxfKa50uOXnC1siB6KJr0TqG2Q51CEQASg6DI2TqkWp0nxde2hp5L46l
	 VQ5vixtS/h7sA==
Message-ID: <sashiko-outbox-291106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/14] md: fix underflow for bad blocks that start
 before data_offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229022432.3438712-2-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229022432.3438712-2-dayou5941@163.com>
Content-Type: text/plain; charset=utf-8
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
Date: Tue, 29 Dec 2026 02:47:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: unlocked multi-read data race on rdev->data_offset in
  is_badblock()
--

commit 1b5a89fbe03a1d740a0c5b9ef971c7851d4b704f
Author: Li Youhong <liyouhong@kylinos.cn>

md: fix underflow for bad blocks that start before data_offset

This commit trims the bad block range returned by badblocks_check() in
is_badblock() to rdev->data_offset before subtracting rdev->data_offset
from *first_bad, preventing underflow when a bad range starts before
data_offset.

> diff --git a/drivers/md/md.h b/drivers/md/md.h
> index a42d1ae600316..50b932b568eda 100644
> --- a/drivers/md/md.h
> +++ b/drivers/md/md.h
> @@ -303,8 +303,14 @@ static inline int is_badblock(struct md_rdev *rdev, =
sector_t s, sector_t sectors
>  		int rv =3D badblocks_check(&rdev->badblocks, rdev->data_offset + s,
>  					sectors,
>  					first_bad, bad_sectors);
> -		if (rv)
> +		if (rv) {
> +			/* The bad range can start before data_offset */
> +			if (*first_bad < rdev->data_offset) {
> +				*bad_sectors -=3D rdev->data_offset - *first_bad;
> +				*first_bad =3D rdev->data_offset;
> +			}
>  			*first_bad -=3D rdev->data_offset;
> +		}
>  		return rv;
>  	}
>  	return 0;

[Severity: Medium]
Can concurrent updates to rdev->data_offset in md_finish_reshape()
underflow *bad_sectors here?

At reshape completion, end_reshape() calls md_finish_reshape() holding
only conf->device_lock without freezing normal I/O, while I/O paths such
as raid10_write_request() call is_badblock() without conf->device_lock:

CPU0                                 CPU1
raid10_write_request()
  is_badblock()
    badblocks_check(..., D_old + s, ...)
                                     end_reshape()
                                       spin_lock_irq(&conf->device_lock)
                                       md_finish_reshape()
                                         rdev->data_offset =3D D_new
                                       spin_unlock_irq(&conf->device_lock)
    if (*first_bad < D_new)
      *bad_sectors -=3D D_new - *first_bad  <-- underflow

Because badblocks_check() takes a pointer into *rdev, the compiler reloads
rdev->data_offset afterwards.  If rdev->data_offset increases from D_old to
D_new and the bad range found at D_old + s ends at or before D_new,
subtracting D_new - *first_bad underflows the unsigned sector_t
*bad_sectors.

If rdev->data_offset instead increases between *first_bad =3D
rdev->data_offset and *first_bad -=3D rdev->data_offset, *first_bad also
underflows, leaving callers like raid10_write_request() with a negative
max_sectors and issuing writes to known bad blocks.  The plain unlocked
64-bit loads and stores on rdev->data_offset are also a data race and can
tear on 32-bit architectures.

Snapshotting rdev->data_offset once before badblocks_check() with
appropriate synchronization (or READ_ONCE()/WRITE_ONCE() where 64-bit
accesses are atomic) avoids the multi-read underflow.  Note that the later
commit "md/raid10: use the data IO offset for bad block accounting"
snapshots rdev->data_offset into a local variable, mitigating the
multi-read underflow on 64-bit platforms, though the plain unlocked 64-bit
access remains and this commit carries Cc: stable@vger.kernel.org.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D12

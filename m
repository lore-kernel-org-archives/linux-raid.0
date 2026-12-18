Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585227;
	b=jzvtkNYU0irnQGR2Xkuekr2YSRsjHCXqAd6gpNHbBGnkmat7fjlpnJkII4nm6G4L7/4g
	 Oz0lxjPNAaN1mn+/0dP6C4a6vP9VMiu4NojWJFPH+ITHmlxbGJL80pYkgWbMnVPm/MfDa
	 NhCAaBdy7ezvYvn9ncn/NjSToEKGEQxdX9hwovbNHKDAv8SkBy7DnLFeDvV/NWuYcHH2H
	 tRty1sfLV81MtKH1hzA8Y/bhQUjqcBgfBLAOUazdhNTD+6l0VnEaObCYWAWycnUNIbwJg
	 Z++jc6EMSlS8gBE27+kdfW1lyl6SXfiNHG0ved9T9wWQQr7Vbsy2o3Pd2E0hll8z6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=97TdKaljcreyYmadW5Pv2MJRsVipPvGbnQGiY+oU4ag=;
	b=QB3lKUrTDBx1teSWVcSGsPzf9eJfnGyVWXsaPI7ZqLtpBF5xNo0nQD4sUjcUrabri3SI
	 GdYUWmoJ4wmGmD6FmoCLtJ04MpcQsU+yN6lR/VgEjiWy+aUiKBgYlAO+A6JsxVbRjENE5
	 R3MfyIl4KgiR+p7d3QHety4ExxWEYeKLSPM4mIMB+VTyXWo8YES6Wsul4jjSSZ709WwjV
	 PR8MFXlxsAoqAf8wII0LRdG/xHd/Oy63IoaqL45OKxB2I9vXMz0mFWalAD6CjGaMfMQn/
	 2ryel9uALUOm1omxe1yY05pqsckTbQMssZeuukHKdlO/QO42/+zzwstMvR+7eFqhZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ownufgge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3A8606A684
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ownufgge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F871F000D9;
	Fri, 18 Dec 2026 09:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585227;
	bh=97TdKaljcreyYmadW5Pv2MJRsVipPvGbnQGiY+oU4ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OwnufggeG9CNJlVi381XmtnKYWv5EOKFj99GkZzsa96QSVS4PH1XWIM3Dbi2ATMnI
	 AfLTYCzlXwqGFEdZd5raXcxUxK5f/DK3amplWemX6CMPy1VCHxembNygeZVX/BUzmL
	 OcTxsg974ewMyFbBjneFvs0+2sNWER1u44F3lb4+Wnv3Oiiv96JMPWovcqZee7dMgK
	 pchrdL+GGjWfnNxEthQ3FEQxYZrZKuE6slVRbPjh20im3n002rfR1Z7lrH+WPnr7EP
	 7R7jzsf6O7d0YO43R9CzRYm106Ivth6xz3tt/E+p4KwKTNFI9AYNMCTomO0pDYdmv2
	 1nWswfcd2Hdhw==
Message-ID: <sashiko-outbox-277121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] md/raid10: fix wrong data offset for read error
 with reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261218085425.1168894-4-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
 <20261218085425.1168894-4-dayou5941@163.com>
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
Date: Fri, 18 Dec 2026 09:13:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: fix_read_error() uses wrong data_offset via
  choose_data_offset()
--

commit 8ccd235cccacba8c88c0c3dc26ca33aeab60c5ca
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for read error with reshape

This commit adds sync_page_io_at() so callers can pass an explicit data
offset, and updates raid10 read-error handling to use it with
choose_data_offset() instead of sync_page_io().

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..70ae36ddd88cd 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -2615,12 +2619,13 @@ static void fix_read_error(struct r10conf *conf, =
struct mddev *mddev, struct r10
>  					      r10_bio->devs[sl].addr + sect,
>  					      s) =3D=3D 0) {
>  				atomic_inc(&rdev->nr_pending);
> -				success =3D sync_page_io(rdev,
> -						       r10_bio->devs[sl].addr +
> -						       sect,
> -						       s<<9,
> -						       conf->tmppage,
> -						       REQ_OP_READ, false);
> +				success =3D sync_page_io_at(rdev,
> +							  r10_bio->devs[sl].addr +
> +							  sect,
> +							  s<<9,
> +							  conf->tmppage,
> +							  REQ_OP_READ,
> +							  choose_data_offset(r10_bio, rdev));
>  				rdev_dec_pending(rdev, mddev);
>  				if (success)
>  					break;
> @@ -2666,7 +2671,8 @@ static void fix_read_error(struct r10conf *conf, st=
ruct mddev *mddev, struct r10
>  			if (r10_sync_page_io(rdev,
>  					     r10_bio->devs[sl].addr +
>  					     sect,
> -					     s, conf->tmppage, REQ_OP_WRITE)
> +					     s, conf->tmppage, REQ_OP_WRITE,
> +					     choose_data_offset(r10_bio, rdev))
>  			    =3D=3D 0) {
>  				/* Well, this device is dead */
>  				pr_notice("md/raid10:%s: read correction write failed (%d sectors at=
 %llu on %pg)\n",
> @@ -2698,7 +2704,8 @@ static void fix_read_error(struct r10conf *conf, st=
ruct mddev *mddev, struct r10
>  			switch (r10_sync_page_io(rdev,
>  					     r10_bio->devs[sl].addr +
>  					     sect,
> -					     s, conf->tmppage, REQ_OP_READ)) {
> +					     s, conf->tmppage, REQ_OP_READ,
> +					     choose_data_offset(r10_bio, rdev))) {
>  			case 0:
>  				/* Well, this device is dead */
>  				pr_notice("md/raid10:%s: unable to read back corrected sectors (%d s=
ectors at %llu on %pg)\n",

[Severity: High]
Can fix_read_error() read or overwrite the wrong data offset when a reshape
is frozen, interrupted, or restarting?

choose_data_offset() checks MD_RECOVERY_RESHAPE rather than
conf->reshape_progress:

drivers/md/raid10.c:choose_data_offset() {
	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
	    test_bit(R10BIO_Previous, &r10_bio->state))
		return rdev->data_offset;
	else
		return rdev->new_data_offset;
}

When a reshape with new_data_offset !=3D data_offset is frozen via sysfs or
interrupted, md_reap_sync_thread() clears MD_RECOVERY_RESHAPE while
conf->reshape_progress and mddev->reshape_position stay active.  For an
already-reshaped sector (R10BIO_Previous cleared by raid10_find_phys()),
choose_data_offset() returns rdev->data_offset instead of
rdev->new_data_offset, regressing against sync_page_io() which checked
mddev->reshape_position !=3D MaxSector.

In addition, fix_read_error() evaluates choose_data_offset() separately for
the read, write-back, and read-back without exclusion against
md_start_sync(), which skips mddev_suspend() when reshape_position !=3D
MaxSector:

CPU0 (raid10d)                    CPU1 (md_misc_wq)
fix_read_error()
  choose_data_offset() -> data_offset
  sync_page_io_at(..., REQ_OP_READ)
                                  md_start_sync()
                                    md_choose_sync_action()
                                      set_bit(MD_RECOVERY_RESHAPE, ...)
  choose_data_offset() -> new_data_offset
  r10_sync_page_io(..., REQ_OP_WRITE)
    <-- writes stale data to new_data_offset

That interleaving silently corrupts the mirror with stale data from
rdev->data_offset.  Checking conf->reshape_progress =3D=3D MaxSector in
choose_data_offset() (as raid5 does in use_new_offset()) and caching the
chosen offset across the read and write-back in fix_read_error() would avoid
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085425.1168=
894-1-dayou5941@163.com?part=3D3

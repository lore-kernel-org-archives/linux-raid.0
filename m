Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422672;
	b=eRb3XL4Q1tF65V3qDCOcPx034vWG8GbK44KXtJ5zu10AlQCuIIARyb3JKf6IlURC9RDr
	 ts84U5e/qFzUBMgibPM7HRrI35KBwSL+VLvXMQlrpZZFj7X1QRXNIfKwO/tDr0ciLd4yO
	 QYavc8toMC8DtV5aoAqR2WRf/pYNcY7iEPq9cQM+dkijcx6cC750LIL1BSd6Bb3b27edr
	 X/LpwmwG5rM97dvMedYXRHT944YHxjDMmydtahDRTTuwCmSpfGWzEXhwFepzsdb33crKe
	 BH8MkBCY/1r0nKqJy982dcVeiISxr3nuvufEtISoSDNaEDVywhZEoUPoedZgNbUmbVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
	b=VEUQ4X+eWyHq8C8kkRYOffaLGuob4BGz6DI/jjQZGJaqh5rsLQNgnAYvy9FYx9TWbiJT
	 7fLib+awcZyBJFiAV18zS04x3hvod4M9tTnmt0MsGpMsGxaiGWR7rYSHhKEmvDbdsoZS6
	 04UbFUMDf/z3lT3MA7l7YGPOtKzgLGIInrDsu9ZsBfrnmqZeqTPmneyqWREGcttcATlmR
	 Ubd4VZf2lJMkmlNMKT1pbSTWYar3ASVa+IYDm7vUPbah3EkLaBqFlAbQ5CJ3JB62AUKj+
	 y2Wz2Y3FRmBow795Js7cSknYkraHjuqa9KwpTPp0hO3TQAlEitDsFPF3ux1Oe9ynoLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=PXf7dUqi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CAF606A324
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 12:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CAF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=PXf7dUqi
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526b7c6d42so27471166b.3
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 04:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797422670; cv=none;
        d=google.com; s=arc-20260327;
        b=fuM0xpBs2rxvPv5S6WLr8v7fw41h/fNo36q97DJQ1nuI1OBPPzYaYNppBwmxEtvlSB
         gMMbVy1PA4eJPCeUfd2QRq7aagOAS+A2/4VeYjpj1UIMjWlglaTy5H9SgeX2+3cBOcmx
         6M/zLdFvpBuQWhkDCyJbN2oLjM0Mw6v61KRElAwFbWScXdOrrB7t/dTMJdw4EmSxmBW0
         3dbEdaUreKdzT+npTkVhb7x2Iq1oJhfoA8yHP1qzFJiWdhRHcdiSsdRypX32Tu9awZGW
         T9vjoOBeVWfpRdTzvm2kneKgeOXt1knh7ApMJbWKxSsdFBaKE9paKZmU2eKnEKDNMxQS
         kgSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        fh=mTP6TkWV1IhQRgyhsEpYqIpiXvhDlZKdHAfNRdOTDjk=;
        b=dEz1rKYPA33gYKCB1t1Oo1LUzu4+b2wVvUCvkv4SujvkpPChNEYx1mTMQf6dO5pNo3
         WBPmG/FD+Z5/9CnN5cx7UT5Hc1PebbQyYinqwvix3qLDjAARmlPWHDq/GvuqdrhtV35M
         JVXBIYb48iN32vd+aFKgwrp63Kr5W/TMxzF9xfTmjAyp7WLXUH+hLxagSQq+389APEWb
         eQlOUyWDSMGs1emQ4UTc8/XfXmBGNXuvCtqVA571XgUg/svTTL1LU3JBv5kSPyIA5F0e
         TUvfa4nXvBtvnGUP+k0Fw41jCCh5PFupN7zbbKfgJu2GWKaOWWJ+JkAhu+R18F6/XgR6
         T4ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797422670; x=1798027470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        b=PXf7dUqiUDezfhpQtT1v+ZuJKzLjzzcl0n83I3sShQvHDEVeghtOJ/nN5C80Dw7Mtk
         7+IaGZoxRdrU+90aBXrJcSJG+HFRUen0LisIpaGoK5Rfriq2skU6yFbjgNb9ba1K8YaQ
         AO9ORGYOE8x2RjH+GCQpoj7ZoIYHAOlrQzqKlCGSBmxgoa/f2M1glSKHCxDfq/JnHUTy
         +NvKNpDorF3R//xhLZLg0vAq1vZD2njdtFFXLl4HXrJheRRPHTcoNcozMq8gFUFvv3IL
         kJ5Ee61F3C0toN4caC1qClNoqYdBHVSO9Al7Jm1ISw70Ql4njqCiost4kes0wsX7+P1x
         p6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422670; x=1798027470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhXW7ZFHLj9vbFWnlld4rYHqITkBauIeocjp+ZeTKY8=;
        b=vQW5/Wt7VWe6LfVzv6REttCaf83JK0/HIkam+Il2Snl2Q5t5oDEN5bFgF8PPZE4kae
         TfFSPVIi4DUp4wZC6o8Yn1m/+gKIutRkYU0B+tc622MPj5zLVHB1YtRO9K/mwPmNTNG4
         CrGbTSe8fsrc1fNAjyXl3L9Rna+TOa/S30UID9QsihrMOxf4IOmkLIEArH6kzXDirND8
         6CDvkkevgSlCtP9Hn2by4a0HBtYa36Tp+NgrTm/KH1DMmQGYUBSBn7mCjopqoTtWg/yz
         61LEJexurSMlYYco+ujjelMNet4S5zkGTaPyzdwFSGGzjpPTGhl0dwuQ+t+MlRhnakTx
         B7Ew==
X-Gm-Message-State: AB4q+uGQ3M+Xzx34nPKaSvk5TRaaILBjGGcVmjsfKPleDUs1mra0YhF+
	MkyEi1gt015F6+98aVQvfXuadzRVKfI5iXfwW7k5c8SX+XTUZ5B4vVeu6rT+Y25FSWQrPsZt6tF
	QHjvqBbrHT/ns/8NWzWzmMbYy+/Syby3bB6/dy1doOBgdWbD9Df4Ql6I=
X-Gm-Gg: AZFdTZcjY1jvTqsV90AxkwyL4Q6vji7NfpqE5KSufBwoCMESVfjpCRl5WSLzJDo7lqa
	YSoht/Xs/tGV94XW3RhYIdgdfF53DLLnsQ+RXuvoMSiYXnBxuTHrMKYAGNAAWALbllhsB1e/OxB
	054/G30VG5jhS031GJF0Fw/kXNBMgCYF/ymMxgLlWzpn1k01I2C+1BX7KC0342Do87BanCVU7SA
	wPBH2n5sehy9Z5PTG+skKHZbTyLKIQJDTWdDMs2TR1wQQeBQoAb1ylFYBnb2IExEuPIOTSHM8gu
	dq9p9TUsM8OOk/0Dn5WyqH+9f1j/5ASfaltfBTFPFk7Yzpevo9z5fGVqQZGPwOTa4XqNzhRUK5E
	OdRK3HOi5eQnGZpwwnofjUeJDZmHs/wwVe79nFvA7UI6UOMLov50QTo1cxQ==
X-Received: by 2002:a17:907:c96:b0:c55:8557:5a7d with SMTP id
 a640c23a62f3a-c566e41c76bmr222642466b.1.1797422669876; Wed, 16 Dec 2026
 04:04:29 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
 <sashiko-outbox-272842@kernel.org>
In-Reply-To: <sashiko-outbox-272842@kernel.org>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 13:04:18 +0100
X-Gm-Features: Aa3M54pGb02MzHoD2o7p-_5xFnnK1CQygeiWQXl88TGQNDkxl7XdHZJPEqFYsz4
Message-ID: <CAMGffEnnH59DtiGcM69VOmq9NsNa3BZUrHduBfvFw_e07S9u_g@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the feedback, both points are valid. I'll work on the race
condition and documentation in the next version.

Thanks,

On Wed, Dec 16, 2026 at 12:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] block: blk_disk_commit_limits() races with bio submission on
>   q->limits
> - [Low] block: undocumented concurrency and lock rules for
>   fops->suspend/resume
> --
>
> commit 23902af691304d6ce418b815b16a6911da546f54
> Author: Jack Wang <jinpu.wang@cloud.ionos.com>
>
> block: suspend bio based disks around queue limits updates
>
> This commit adds optional ->suspend() and ->resume() callbacks to
> block_device_operations so sysfs queue limit updates can suspend
> bio-based disks before taking q->limits_lock instead of freezing the
> queue under q->limits_lock.
>
> > diff --git a/block/blk.h b/block/blk.h
> > index ed21724726223..980abf56078a9 100644
> > --- a/block/blk.h
> > +++ b/block/blk.h
> > @@ -661,6 +661,27 @@ void bdev_set_nr_sectors(struct block_device *bdev=
, sector_t sectors);
>
> [ ... ]
>
> > +static inline int blk_disk_commit_limits(struct gendisk *disk,
> > +                                      struct queue_limits *lim)
> > +     __releases(&disk->queue->limits_lock)
> > +{
> > +     if (disk->fops->suspend)
> > +             return queue_limits_commit_update(disk->queue, lim);
> > +     return queue_limits_commit_update_frozen(disk->queue, lim);
> > +}
>
> [Severity: Medium]
> Can calling queue_limits_commit_update() without freezing the queue race
> with concurrent bio submissions reading q->limits?
>
> Without blk_mq_freeze_queue(), bio_queue_enter() still succeeds while the
> disk is suspended, so __submit_bio() reads disk->queue->limits.features
> and enters disk->fops->submit_bio() concurrently with the plain struct
> assignment q->limits =3D *lim in queue_limits_commit_update():
>
> CPU0 (sysfs store)                CPU1 (bio submission)
> blk_disk_suspend(disk)
> queue_limits_start_update(q)
>                                   __submit_bio()
>                                     bio_queue_enter(bio) (succeeds)
>                                     read limits.features
>                                     md_submit_bio()
> blk_disk_commit_limits()
>   queue_limits_commit_update()
>     q->limits =3D *lim                bio_split_to_limits(bio)  <-- data =
race
>
> In md, md_submit_bio() calls bio_split_to_limits() before
> md_handle_request() checks for array suspension.  A concurrent store can
> cause torn or inconsistent reads of q->limits, such as max_sectors tearin=
g
> to 0 and failing valid I/O with -EINVAL in bio_split_io_at().
>
> Bios already split under old limits and parked at the driver suspend poin=
t
> can also execute after blk_disk_resume() violating the newly committed
> limits.
>
> > diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> > index 0c20102306329..0011b7c0740fc 100644
> > --- a/include/linux/blkdev.h
> > +++ b/include/linux/blkdev.h
> > @@ -1601,6 +1601,13 @@ struct block_device_operations {
> >                       enum blk_unique_id id_type);
> >       int (*init_dma_buf_io_ctx)(struct block_device *,
> >                                  struct dma_buf_io_ctx *);
> > +     /*
> > +      * Optional, for bio based drivers that cannot be frozen under
> > +      * q->limits_lock: stop I/O around a sysfs limits update.  Called
> > +      * before q->limits_lock is taken, with no queue frozen.
> > +      */
> > +     int (*suspend)(struct gendisk *disk);
> > +     void (*resume)(struct gendisk *disk);
> >       struct module *owner;
> >       const struct pr_ops *pr_ops;
>
> [Severity: Low]
> Should this comment document the concurrency, lock ordering, and return
> value contracts for ->suspend() and ->resume()?
>
> queue_attr_store() and flag_store() call blk_disk_suspend() and
> blk_disk_resume() with no outer lock held, so concurrent sysfs writes can
> overlap.  Implementations must be thread-safe and refcount nested suspend=
s
> so one ->resume() does not unblock I/O while another update is in flight.
>
> Both callers also run under kernfs active protection, which del_gendisk()
> waits on, so ->suspend() and ->resume() must not acquire locks held acros=
s
> del_gendisk() or q->limits_lock.
>
> Both callbacks must also be set together, and ->suspend() must return 0 o=
r
> a negative errno since non-zero values are returned directly as the sysfs
> store result without calling ->resume().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.60=
9655-1-jinpu.wang@ionos.com?part=3D1

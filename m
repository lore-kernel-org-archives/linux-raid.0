Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421944;
	b=HBSc+j1tyIT/p3M55shONFiN8OM5DwRnHFFh/hLdVvflqBvj6yuWtyxO1bTwn7Zyk5IA
	 Tqlb+miv32AavdFL72+YBYNTm+veMY7NVePHFPgxBlZuboKz9j/XpORRfWPSp9X223E1u
	 HApE6uig/1luU5YWqb5oKgJ8B9GSCNIbP1PfjodLyRwm8R02wjVudOom2w0rj1nwG9WIP
	 tew9jEgUI6PaICkonP3Dmv9W1xxBGYNPVg5+0iouzE0kENh4ixoyI3dZAZ1oj4Wi9OyV4
	 /P32gLbwjiMQnqdKt8nsxpY2h2Al9coa/Ya+tj8akZOcBHplK6XhKKRAZ3zOq+SbUuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
	b=5FcvzE4GwAyIE9j7+bJ0SU6WesLNxvujynSdu20/BFc260hpP7EZZFHuIsQmraWXuGNh
	 dMNHeHMWJR57mLmACay/wTDyr0SUGF1lLPKxo3GT2QEe1G2NjSGtYeSbQf+TMM8ZGfPW2
	 8YjhdFq63b88sVkjJw6bXgLyGLx3cUq8L0RuoMbI8jnFvQFAl6dUpRqk0ijULVmQWC+V/
	 cL6+MKLiE6vpA4FbxJ6BwgvdmjV5OL+xqi47foNsk4eOInrk5lpHyMQx73lApMAiMueOE
	 pWOG/by0sitX5P0XOeHuAK3dJG1/SP2t9ixpw9qctM7xsZGskAhh2Xww2FiKTLdVyww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=ED8cmopw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28FE606A31D
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 11:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=ED8cmopw
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526b7c6d42so27344966b.3
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 03:52:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797421941; cv=none;
        d=google.com; s=arc-20260327;
        b=mO781vyyzdh6AKr0GmHgBk7iMKqV5vk+Imb+WwmmtnxxF3tuUfroP2zHG0lmWseUVL
         km+3Mmnzj/xnkbTD9yFidE/fVyrkCln9wmIafJPX94dBSt884Ya1ux8qdsUlSvnQ03kL
         FAKLhOFGGOHZ0PvLeAa1/ueh8q0mmn3J7EJ4EtOKUl4Rycnf5OeEtJSkSwtP+jqECATK
         u3sRIM7oVJyf3WsSkSkmZJDcPwa/aVoPZDFQw7NGVKKieCOeSIv6uRdLFCtJKM7XLToL
         X4AL2m2Yuziv+IYEEKTQrk8a65N0D+FnkpjbVorzXqSzpxOht9LYzeq7OzZyLMv36n8S
         6G/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        fh=mTP6TkWV1IhQRgyhsEpYqIpiXvhDlZKdHAfNRdOTDjk=;
        b=W4zuwUU/pTUqaKGShDEdV75IY7CUnryPgbBQPxKcH9CFmH0gEpx4ugYaq/s4d5Nh8t
         M0+jTwyQmuekSpDkEDcvWXG0wExy9La95Y8UYszPqA8dREGEh15eIU8Qz8nOEtjlvHnC
         UcSGoEkCI6cXm6eUpORdECG8stOKxpzZV4WoovGF3a+fgzngPOl3TH/V/BQJAgExzNXL
         b3lp3rgH2M14BQwTXx/CCCB7A2ZgrCW6UooIQutYHUHFjiPwo4AJp9iilcrzlB/ppcFu
         NftB9T2Th7dKcL5GsbQMfgOcGJWdRtXYvT+uUcZaYfh0nH6AJs3FdJ7xnbr+XdzcxNXq
         jBWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797421941; x=1798026741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        b=ED8cmopw6vNi6VZ4/s6BA2u/OhknU5I4tjD/XD/SFxyM7xkFpLWGCAq/ssiFK4nhiG
         8RtG+SpI+U6hbn2xyN16qhJFCrB62fRBF+FilnO/dmvN9S/xoS6sbYgvUj5zWbp6KSwP
         t0EV1Shxli+G5J6m0NaDrvrBW+wrKpoHOI5Yjpu0zUyoaMdin6RIESs2DVKG2tSr2sUr
         wXBSJcKAm82qIdg26lXBQXz1M5OAksmp4NggMAK8yEWcO8odfApgXcXn5o2RkouVGSIk
         sp8l1WUIqPEJxkkaOvPYI1UMfZ5DxQSVNiCfLZGVM8V5YB9nkA13QGSE3DiyWkQ2mKdR
         vCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421941; x=1798026741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNQeM11s9MD3aLh605k55t/ZeDyMxIHo0WqYA0L+7Gw=;
        b=NXwGAYSaZmiQauGDuNKqn0jyZKsQCaZuuXOP36yEEUEaig9/b8jCnc8DwWZVrpB1br
         1BPNy8g+ux2gru1HQ3SSBeYLoLYKOb1xR8UM8huy1b3QmEGjwcaYEtyTwg1+dUEOervP
         BbXnPyWEkDN3tT45uJUFaOgBLzru3HRcNJ0FrvVxaU/NfNrmfQhF3knmpkI0EKzubMpD
         jeahFvNMtY3xYqd3L4NzkWIGyyM/faHE6/4RV+NMgIjdg9e3Tnzu1LIIluwaP1bIJZlL
         liTJnVLPuZPkNY9dpt1hUp5tiTAVPv8HAn6WZ5ZLhEWnPiqsMs5Jp89AdDYtJ5ElPjKM
         RvUA==
X-Gm-Message-State: AB4q+uFWLClF1mx1KdDBXdipIzaZDRV9uYiBT3kVJlURVqwWG4unTUkO
	ToUTIcAVzEqDpWS15dfdvvjU38HhWY7VTo6/Ce6LlklgK3H6qy3AwdfzQzxnsloyDrizDPuVzgS
	i0CLOYi6ice8RZHqWPzj7EBsBRTfUHA0BJldbsyZyLQ==
X-Gm-Gg: AZFdTZfBs8Q6jYGfZB5Ahh+B15tZxPQiRaHgyDUtHS/pBpcwL9jOpxveJnj5vFf0LRg
	1zL7haPkLpozS80FSoeQPrG+UEzFQVKk1TIZtd1YpjsJkoi+QVlsfq5Rw1A0PACuL+zNxecwYbZ
	BRjtAP5iDFrN9L1exlB/B48nBX03uPDpUTGRxlPrX2PEwziDq+L2kszpdKlOV91NJxC4XyE62hG
	TPRcOS0Ag6K3hQCW2MtSPUSWLibhrZ4+AOeYZLsz06lLn0JJWY1ulG5GZnqpqWw//WB9XVHf4a7
	/XDWZNZvsCWPlBr5AKo58nP2t9rDOielHPukvwWXM9KRax08sX1W25U4jxkvX2IdE9COpDb4y3I
	av2dW9SuRx1zOzckpPyolZtns6V+vmyZoBLzTD5X99CIJpIMgNPMqquQSOQ==
X-Received: by 2002:a17:906:ccc6:b0:c51:f757:12ee with SMTP id
 a640c23a62f3a-c566e6090d1mr214853966b.3.1797421941328; Wed, 16 Dec 2026
 03:52:21 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-3-jinpu.wang@ionos.com>
 <sashiko-outbox-272859@kernel.org>
In-Reply-To: <sashiko-outbox-272859@kernel.org>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 12:52:08 +0100
X-Gm-Features: Aa3M54p-llE5hn2hm7ah-ZU5BbpyUYCF-YNO1wr0cXCPr18WmCxypHxftTFGfQs
Message-ID: <CAMGffEkL4r099AzE+hW=v+pKM8NO3iNAQmp8_C4JWdyad_6qmw@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] md: suspend the array instead of freezing the
 queue for limits updates
To: sashiko-reviews@lists.linux.dev
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review.

I will address the issue in the next version by moving
bio_split_to_limits() in md_submit_bio() to run after active_io is
taken, so mddev_suspend() waits for the split as well. Will test.

Best regards,
Jinpu


On Wed, Dec 16, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] md: data race on q->limits during md_suspend_disk() sysfs
>   limit updates
> --
>
> commit fb4e7f8f7b2ddc5bf9fab4b497ad2f4a5d3fd5eb
> Author: Jack Wang <jinpu.wang@cloud.ionos.com>
>
> md: suspend the array instead of freezing the queue for limits updates
>
> This patch wires mddev_suspend() and mddev_resume() into md_fops so that
> sysfs queue limit updates suspend the MD array instead of freezing the
> block queue.
>
> > diff --git a/drivers/md/md.c b/drivers/md/md.c
> > index 03e35386a8028..c9fa4e99569a7 100644
> > --- a/drivers/md/md.c
> > +++ b/drivers/md/md.c
> > @@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendi=
sk *disk, unsigned int clearing)
> >       return ret;
> >  }
> >
> > +static int md_suspend_disk(struct gendisk *disk)
> > +{
> > +     return mddev_suspend(disk->private_data, true);
> > +}
> > +
> > +static void md_resume_disk(struct gendisk *disk)
> > +{
> > +     mddev_resume(disk->private_data);
> > +}
> > +
> >  static void md_free_disk(struct gendisk *disk)
> >  {
> >       struct mddev *mddev =3D disk->private_data;
> > @@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =3D
> >       .getgeo         =3D md_getgeo,
> >       .check_events   =3D md_check_events,
> >       .set_read_only  =3D md_set_read_only,
> > +     .suspend        =3D md_suspend_disk,
> > +     .resume         =3D md_resume_disk,
> >       .free_disk      =3D md_free_disk,
> >  };
>
> [Severity: Medium]
> Can committing q->limits under mddev_suspend() race with concurrent
> readers in bio_split_to_limits() and fail valid I/O with -EINVAL?
>
> When md_fops.suspend is set, blk_disk_commit_limits() calls
> queue_limits_commit_update() without freezing the queue.  Because
> mddev_suspend() only drains mddev->active_io and sets mddev->suspended,
> newly submitted bios still enter __submit_bio() and md_submit_bio() befor=
e
> md_handle_request() checks is_suspended():
>
> CPU0                              CPU1
> queue_attr_store()
>   blk_disk_suspend()
>     mddev_suspend()               __submit_bio()
>   blk_disk_commit_limits()          md_submit_bio()
>     queue_limits_commit_update()      bio_split_to_limits()
>       q->limits =3D *lim;                 get_max_io_size()
>                                           lim->max_sectors  <-- data race
>                                       md_handle_request()
>                                         is_suspended()
>
> queue_limits_commit_update() performs an unannotated struct copy
> q->limits =3D *lim concurrently with unlocked plain reads of q->limits
> (such as lim->max_sectors in get_max_io_size() and limits.features in
> __submit_bio()), which triggers KCSAN data-race reports during sysfs
> limit updates.
>
> On non-word-atomic memcpy implementations (such as generic byte-wise
> memcpy or rep movsb), updating max_sectors_kb across a byte boundary (for
> example 64 KB to 128 KB) can transiently tear q->limits.max_sectors to 0.
> Since bio_split_rw() has no zero guard, get_max_io_size() returns 0 and
> bio_split_io_at() fails a valid read or write bio with BLK_STS_INVAL.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.60=
9655-1-jinpu.wang@ionos.com?part=3D2

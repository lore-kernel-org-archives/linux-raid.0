Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=zH/MM7PB8z+ybv4vGyG9s83cEoI5xDU1c+BJsSSK4U74GbCcVUUllKiRr9MolofMPKwY
	 uDAvj5o65TXuU2TicclLsQWvcURp88y/32a0q36m18XyEBtjEXyxF1o/nK9bShUoFeoXA
	 iKrkGodIBykBkeTOx7mhNR4OmqniS7InofONRajOoqLcXEpN3QbHKv36zvfM7MwX3A845
	 NRaQrXPdp8UNpBoKT0ZNKraaJ88+EV+lhP5VD5siC6NjqUW39V0zlUgAyuOYf1XWDa03K
	 mnyZokkvl+2oSo6f/L9H2zkqEO+YkG9lZowwNhRccuKDBUCXXecmjllU+2TQ7Z5jO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:DKIM-Signature:To:Cc:X-Lms-Return-Path:In-Reply-To:
	 Content-Type:From:Subject:Content-Transfer-Encoding:Reply-To:
	 References:Received:User-Agent:Date:Message-Id:Mime-Version:
	 X-Original-From;
	bh=5yoz3fgD6nVWy+tNWAUyTJK+srNAvFPdOb5uKWydYvo=;
	b=mPc1P1VBDtE+4xs9pb5Fat5Q7gzYxOA7iS9Gr39dX8PJbVb7bH10NktaJ7B2HZolaOC9
	 q6E9c4yjPI3JNrHjL2RakpNLHDu6wcu0TKwaeA03+wJZ/embyTPqSYJY83Hd3zptVdJZZ
	 BcHGxJOyKGDz1a/LbSzmI/pQYyV76D0KipSNDA8kMQCQJ87t3z/nuGXUdR6tBH9aY90bj
	 THmYhLKGzT90tg50F/9WMn4O8bXKT35XDwbDfPBEQ5p7zOql1KAZroumKHeYN0UgYvG9H
	 oU90KqO4l+2fHMhnL7Q4F/7hjexTQfNnHMAxAOq9Nqi1gI6UiAYb8gh2abtGoQZUu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ieFloQdo;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66CE606A334
	for <linux-raid@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=ieFloQdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796701533;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=5yoz3fgD6nVWy+tNWAUyTJK+srNAvFPdOb5uKWydYvo=;
 b=ieFloQdoHjqOSAD6arf2BCQO9dVqxvRlSYIYeUKKvsrJVJcu0Zfz4mWEgauyFnaCkPFQh0
 zYGpPRXanUqMrlAYb0aixbyeiSHA1EH3ojRDwyO7Xg924y7GxH0YB6TgkhNmlzodWgVC6l
 Q1cbUVMheTd4LVa0+Gdd72r42KTEIkh0XKeDLNrYGLJDRJwl3Z5jOMBZIzx0fJmQYaS8iV
 RMZXYV6lf/f3di7iLTXvQgTz9/onRMwNj+km0Aj5qT33CkJvC9U8OwpIeoDsesKcFXy/8V
 GfbERyZoTwDgkip3yJlBPz9CT1FUhgHJsoQAhVoR0aKkg0z43W9x/pXkpAw8xw==
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b177d5c+9beac6+vger.kernel.org+yukuai@fygo.io>
In-Reply-To: <20261204015835.1258975-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH] md: suspend the array before slot_store() removes a device
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
References: <20261204015835.1258975-1-mc@raidlab.org>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 03:45:31 +0000
User-Agent: Mozilla Thunderbird
Date: Tue, 8 Dec 2026 11:45:28 +0800
Message-Id: <bf5720be-d3cb-4b06-ad59-c3537a73c18f@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: yu kuai <yukuai@fygo.io>

=E5=9C=A8 2026/12/4 9:58, Miroslav Cimerman =E5=86=99=E9=81=93:

> Writing "none" to a member's slot removes the device without suspending
> the array. raid1 and raid10 rely on suspend to keep a device in its
> slot while a write uses it. A write that read the device before the
> removal takes its reference after it. The write then dereferences the
> cleared slot, which is NULL.
>
> Suspend the array for "none", as rdev_attr_store() already does when
> "remove" is written to the state.
>
> Fixes: c891f1fd90e6 ("md: remove flag RemoveSynchronized")
> Reported-by: sashiko-bot<sashiko-bot@kernel.org>
> Closes:https://sashiko.dev/#/patchset/20261127003231.1180197-1-mc@raidlab=
.org?part=3D7
> Cc:stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> The new check uses strncmp() like slot_store(), so the array is
> suspended for every input that removes the device. Would you prefer
> cmd_match() in both places instead or is this ok?
>
> Reproduced on md-7.5 with a test-only delay before the write takes the
> reference: KASAN NULL pointer dereference without this patch.
>
> Prepared with help from an LLM.
>
>   drivers/md/md.c | 6 ++++++
>   1 file changed, 6 insertions(+)
Applied

--=20
Thanks,
Kuai
